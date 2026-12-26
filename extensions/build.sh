#!/bin/bash
# Builds an extension's bottles for one PHP series on this Mac: build.sh <extension> <major.minor> [<git ref>]
# The extension is the repository EXTENSION_SOURCE points at, or, when unset, the GitHub repository that
# ./upstream lists for it, or else the repository of that name beside this one; at HEAD unless a ref is given. Each formula is compiled, bottled, removed, installed again from its bottle and put
# through its formula test. The bottles, their .json and the formula files land in dist/, and both formulae
# stay installed for extensions/test.sh.
#
# The source of a formula is GitHub's archive of the commit. A commit GitHub does not have is packed here
# instead, and everything lands in practice/, which is never published.
set -euo pipefail

USAGE="usage: build.sh <extension> <major.minor> [<git ref>]"
EXTENSION="${1:?$USAGE}"
PHP_SERIES="${2:?$USAGE}"
REF="${3:-HEAD}"

# A Mac that has the published tap installed builds under another name, such as php-io-extensions-practice/tap
TAP="${TAP_NAME:-php-io-extensions/tap}"
HERE="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
ROOT="$(cd "$HERE/.." && pwd -P)"
OUT="$ROOT/dist"
WORK="$(mktemp -d)"
trap 'rm -rf "$WORK"' EXIT

export HOMEBREW_NO_INSTALL_CLEANUP=1 HOMEBREW_NO_ENV_HINTS=1 HOMEBREW_NO_AUTOREMOVE=1

read -r SYSTEM_PHP ZTS_PHP < <(awk -v series="$PHP_SERIES" '$1 == series { print $2, $3 }' "$ROOT/php-series") \
    || { echo "$PHP_SERIES is not listed in $ROOT/php-series" >&2; exit 1; }

# A runner image can carry a Homebrew older than the tap's formulae, which use newer bottle DSL.
# Updated before this checkout is tapped, so the update leaves the checkout alone. A job that builds
# several series updates once itself and says so with BREW_UPDATED.
[ -n "${BREW_UPDATED:-}" ] || brew update --quiet

# Homebrew bottles a formula only from a tap it knows: this checkout is that tap. In a workflow the
# runner may already have the published tap installed; it is set aside here and put back by the
# workflow's last step (repo/tap-checkout.sh).
TAP_DIR="$(brew --repository "$TAP")"
if [ "${GITHUB_ACTIONS:-}" = true ]; then
    bash "$ROOT/repo/tap-checkout.sh" use "$TAP"
fi
if [ ! -e "$TAP_DIR" ]; then
    mkdir -p "$(dirname "$TAP_DIR")"
    ln -s "$ROOT" "$TAP_DIR"
fi
[ "$(cd "$TAP_DIR" && pwd -P)" = "$ROOT" ] \
    || { echo "$TAP is tapped from $TAP_DIR, not from this checkout: brew untap $TAP" >&2; exit 1; }
brew tap shivammathur/php
brew trust --tap "$TAP" shivammathur/php

# Installed by name. A PHP that arrives only as a build dependency is removed with the formula that built
# against it, and the bottle's test and the suite both need it afterwards. Not linked: the formulae use
# each PHP by its own folder, and Homebrew fails a link that meets another PHP's files in bin/.
brew install --skip-link "$SYSTEM_PHP" "$ZTS_PHP"

# An extension kept outside php-io-extensions is cloned from its own repository, which is also where its
# source archive and homepage are
UPSTREAM="$(awk -v extension="$EXTENSION" '$1 == extension { print $2 }' "$HERE/upstream")"

# A clone holds committed files only
SOURCE="$ROOT/../$EXTENSION"
[ -z "$UPSTREAM" ] || SOURCE="https://github.com/$UPSTREAM"
git clone --quiet "${EXTENSION_SOURCE:-$SOURCE}" "$WORK/source"
git -C "$WORK/source" checkout --quiet "$REF"
COMMIT="$(git -C "$WORK/source" rev-parse HEAD)"
# Use the repository checked out by Actions. Its name can differ from the Composer package.
REPOSITORY="${EXTENSION_REPOSITORY:-${UPSTREAM:-$(ruby -rjson -e 'print JSON.parse(File.read(ARGV[0])).fetch("name")' "$WORK/source/composer.json")}}"
export REPOSITORY

URL="https://github.com/$REPOSITORY/archive/$COMMIT.tar.gz"
if ! curl -fsSL --retry 3 -o "$WORK/source.tar.gz" "$URL"; then
    if [ -n "${EXTENSION_REPOSITORY:-}" ]; then
        echo "Cannot publish without the source archive: $URL" >&2
        exit 1
    fi
    OUT="$ROOT/practice"
    mkdir -p "$OUT"
    git -C "$WORK/source" archive --format=tar.gz --prefix="$EXTENSION-$COMMIT/" -o "$OUT/$EXTENSION-$COMMIT.tar.gz" HEAD
    cp "$OUT/$EXTENSION-$COMMIT.tar.gz" "$WORK/source.tar.gz"
    URL="file://$OUT/$EXTENSION-$COMMIT.tar.gz"
    echo "GitHub has no commit $COMMIT of $REPOSITORY: a practice build, into $OUT"
fi
SHA256="$(shasum -a 256 "$WORK/source.tar.gz" | awk '{ print $1 }')"

mkdir -p "$OUT/Formula" "$TAP_DIR/Formula"
# Homebrew core has no libyuv. Each runner needs it before --build-bottle
# can resolve the extension. Only one PHP job per OS uploads the library.
if [ "$EXTENSION" = yuv ]; then
    major="$(sw_vers -productVersion | cut -d. -f1)"
    os="$(awk -v major="$major" '$3 == major { print $1 }' "$ROOT/releases")"
    if grep -q "arm64_${os}:" "$ROOT/Formula/libyuv.rb"; then
        brew install --force-bottle "$TAP/libyuv"
    else
        brew install --build-bottle "$TAP/libyuv"
        if [ "$PHP_SERIES" = "$(awk 'NR == 1 { print $1 }' "$ROOT/php-series")" ]; then
            brew test "$TAP/libyuv"
            lib_version="$(brew list --versions "$TAP/libyuv" | awk '{print $2}')"
            # As with extension formulae, merge.sh adds the bottle block.
            ruby -e 'print File.read(ARGV[0]).sub(/^  bottle do\n.*?^  end\n\n/m, "")' \
                "$ROOT/Formula/libyuv.rb" > "$OUT/Formula/libyuv.rb"
            (cd "$OUT" && brew bottle --json --no-rebuild \
                --root-url "https://github.com/php-io-extensions/homebrew-tap/releases/download/libyuv-$lib_version" \
                "$TAP/libyuv")
        fi
    fi
fi

ruby "$HERE/formula.rb" "$WORK/source" "$URL" "$SHA256" "$PHP_SERIES" "$TAP_DIR/Formula" > "$WORK/written"
VERSION="$(sed -n 1p "$WORK/written")"
read -r -a FORMULAE < <(sed -n 2p "$WORK/written")
MODULE="$(sed -n 3p "$WORK/written").so"
RUNTIME=""

# The Homebrew formulae whose libraries a built module links, by the keg each library resolves to
linked_formulae() {
    otool -L "$1" | tail -n +2 | awk '{ print $1 }' | ruby -e '
        prefix = ARGV[0]
        names = STDIN.each_line.map do |library|
            library = library.strip
            next unless library.start_with?("#{prefix}/")
            path = File.exist?(library) ? File.realpath(library) : library
            path[%r{\A#{Regexp.escape(prefix)}/Cellar/([^/]+)/}, 1]
        end.compact
        puts names.uniq.sort.join(" ")
    ' "$(brew --prefix)"
}

for formula in "${FORMULAE[@]}"; do
    echo "== $formula $VERSION"
    rm -f "$OUT/$formula--"*
    if brew list --formula --versions "$formula" > /dev/null 2>&1; then
        brew uninstall --ignore-dependencies "$formula"
    fi

    brew install --build-bottle "$TAP/$formula"

    # A library the module links has to be installed wherever the bottle is: written in as a run-time
    # dependency, and the formula built again, so the bottle records it. Both formulae of the series link
    # the same libraries, so the second is written with them already.
    LINKED="$(linked_formulae "$(brew --prefix "$TAP/$formula")/$MODULE")"
    if [ "$LINKED" != "$RUNTIME" ]; then
        RUNTIME="$LINKED"
        echo "$MODULE links the libraries of: $RUNTIME"
        ruby "$HERE/formula.rb" "$WORK/source" "$URL" "$SHA256" "$PHP_SERIES" "$TAP_DIR/Formula" "$RUNTIME" > /dev/null
        brew uninstall --ignore-dependencies "$formula"
        brew install --build-bottle "$TAP/$formula"
    fi
    cp "$TAP_DIR/Formula/$formula.rb" "$OUT/Formula/"

    (cd "$OUT" && brew bottle --json \
        --root-url "https://github.com/php-io-extensions/homebrew-tap/releases/download/$EXTENSION-$VERSION" \
        "$TAP/$formula")

    # What a user gets is the bottle, so the bottle is what is tested
    brew uninstall "$formula"
    brew install "$OUT/$formula--$VERSION".*.bottle.tar.gz
    brew test "$TAP/$formula"
done

ls -l "$OUT"
