#!/bin/bash
# Puts the builds of one run into the tap: merge.sh <folder of build outputs>
# The folder holds, at any depth, what extensions/build.sh wrote on each Mac: Formula/*.rb, *.bottle.json and
# *.bottle.tar.gz. Each formula file lands in Formula/ with a bottle block that has one line per macOS release
# built. The bottles are copied to release/<release tag>/ under the names their download addresses use.
#
# A formula already in Formula/ for the same source keeps the bottle lines it has, so a run narrowed to one
# macOS release adds to the published ones. A new version starts its block again.
set -euo pipefail

IN="${1:?usage: merge.sh <folder of build outputs>}"

TAP="php-io-extensions/tap"
HERE="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
ROOT="$(cd "$HERE/.." && pwd -P)"

export HOMEBREW_NO_ENV_HINTS=1

# A runner image can carry a Homebrew older than the formulae, which use newer DSL such as write_file.
# Updated before this checkout is tapped, so the update leaves the checkout alone.
brew update --quiet

# Homebrew writes a bottle block only into a formula of a tap it knows: this checkout is that tap. In a
# workflow the runner may already have the published tap installed; it is set aside here and put back
# by the workflow's last step (repo/tap-checkout.sh).
TAP_DIR="$(brew --repository "$TAP")"
if [ "${GITHUB_ACTIONS:-}" = true ]; then
    bash "$HERE/tap-checkout.sh" use "$TAP"
fi
if [ ! -e "$TAP_DIR" ]; then
    mkdir -p "$(dirname "$TAP_DIR")"
    ln -s "$ROOT" "$TAP_DIR"
fi
[ "$(cd "$TAP_DIR" && pwd -P)" = "$ROOT" ] \
    || { echo "$TAP is tapped from $TAP_DIR, not from this checkout: brew untap $TAP" >&2; exit 1; }
brew trust --tap "$TAP"

without_bottles() {
    ruby -e 'print File.read(ARGV[0]).sub(/^  bottle do\n.*?^  end\n\n/m, "")' "$1"
}

FORMULAE="$(find "$IN" -path '*/Formula/*.rb' -exec basename {} .rb \; | sort -u)"
[ -n "$FORMULAE" ] || { echo "No formula files under $IN" >&2; exit 1; }

mkdir -p "$ROOT/Formula"
rm -rf "$ROOT/release"

for formula in $FORMULAE; do
    incoming="$(find "$IN" -path "*/Formula/$formula.rb" | sort | head -1)"
    published="$ROOT/Formula/$formula.rb"

    JSONS=()
    while IFS= read -r json; do
        JSONS+=("$json")
    done < <(find "$IN" -name "$formula--*.bottle.json" | sort)
    [ "${#JSONS[@]}" -gt 0 ] || { echo "No bottle of $formula under $IN" >&2; exit 1; }

    if [ -f "$published" ] && [ "$(without_bottles "$published")" = "$(cat "$incoming")" ]; then
        brew bottle --merge --write --no-commit --keep-old "${JSONS[@]}"
    else
        cp "$incoming" "$published"
        brew bottle --merge --write --no-commit "${JSONS[@]}"
    fi

    # release/<tag>/<name in the download address>, from each .json: the file brew wrote has another name
    for json in "${JSONS[@]}"; do
        ruby -rjson -e '
            JSON.parse(File.read(ARGV[0])).each_value do |entry|
                tag = entry.fetch("bottle").fetch("root_url").split("/").last
                entry.fetch("bottle").fetch("tags").each_value do |file|
                    puts [tag, file.fetch("local_filename"), file.fetch("filename")].join("\t")
                end
            end
        ' "$json" | while IFS="$(printf '\t')" read -r tag local_name remote_name; do
            mkdir -p "$ROOT/release/$tag"
            cp "$(dirname "$json")/$local_name" "$ROOT/release/$tag/$remote_name"
        done
    done
done

find "$ROOT/release" -type f | sort
