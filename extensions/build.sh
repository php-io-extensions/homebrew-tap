#!/bin/bash
# Builds an extension's two bottles for one PHP series on this Mac: build.sh <extension> <major.minor> [<git ref>]
# The extension is the repository of that name beside this one, or the one EXTENSION_SOURCE points at, at HEAD
# unless a ref is given. Each formula is compiled, bottled, removed, installed again from its bottle and put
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

TAP="php-io-extensions/tap"
HERE="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
ROOT="$(cd "$HERE/.." && pwd -P)"
OUT="$ROOT/dist"
WORK="$(mktemp -d)"
trap 'rm -rf "$WORK"' EXIT

export HOMEBREW_NO_INSTALL_CLEANUP=1 HOMEBREW_NO_ENV_HINTS=1 HOMEBREW_NO_AUTOREMOVE=1

read -r SYSTEM_PHP ZTS_PHP < <(awk -v series="$PHP_SERIES" '$1 == series { print $2, $3 }' "$ROOT/php-series") \
    || { echo "$PHP_SERIES is not listed in $ROOT/php-series" >&2; exit 1; }

# Homebrew bottles a formula only from a tap it knows: this checkout is that tap
TAP_DIR="$(brew --repository "$TAP")"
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

# A clone holds committed files only
git clone --quiet "${EXTENSION_SOURCE:-$ROOT/../$EXTENSION}" "$WORK/source"
git -C "$WORK/source" checkout --quiet "$REF"
COMMIT="$(git -C "$WORK/source" rev-parse HEAD)"
REPOSITORY="$(ruby -rjson -e 'print JSON.parse(File.read(ARGV[0])).fetch("name")' "$WORK/source/composer.json")"

URL="https://github.com/$REPOSITORY/archive/$COMMIT.tar.gz"
if ! curl -fsSL -o "$WORK/source.tar.gz" "$URL"; then
    OUT="$ROOT/practice"
    mkdir -p "$OUT"
    git -C "$WORK/source" archive --format=tar.gz --prefix="$EXTENSION-$COMMIT/" -o "$OUT/$EXTENSION-$COMMIT.tar.gz" HEAD
    cp "$OUT/$EXTENSION-$COMMIT.tar.gz" "$WORK/source.tar.gz"
    URL="file://$OUT/$EXTENSION-$COMMIT.tar.gz"
    echo "GitHub has no commit $COMMIT of $REPOSITORY: a practice build, into $OUT"
fi
SHA256="$(shasum -a 256 "$WORK/source.tar.gz" | awk '{ print $1 }')"

mkdir -p "$OUT/Formula" "$TAP_DIR/Formula"
ruby "$HERE/formula.rb" "$WORK/source" "$URL" "$SHA256" "$PHP_SERIES" "$TAP_DIR/Formula" > "$WORK/written"
VERSION="$(sed -n 1p "$WORK/written")"
read -r -a FORMULAE < <(sed -n 2p "$WORK/written")

for formula in "${FORMULAE[@]}"; do
    echo "== $formula $VERSION"
    cp "$TAP_DIR/Formula/$formula.rb" "$OUT/Formula/"
    rm -f "$OUT/$formula--"*
    if brew list --formula --versions "$formula" > /dev/null 2>&1; then
        brew uninstall --ignore-dependencies "$formula"
    fi

    brew install --build-bottle "$TAP/$formula"
    (cd "$OUT" && brew bottle --json \
        --root-url "https://github.com/php-io-extensions/homebrew-tap/releases/download/$EXTENSION-$VERSION" \
        "$TAP/$formula")

    # What a user gets is the bottle, so the bottle is what is tested
    brew uninstall "$formula"
    brew install "$OUT/$formula--$VERSION".*.bottle.tar.gz
    brew test "$TAP/$formula"
done

ls -l "$OUT"
