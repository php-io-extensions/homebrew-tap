#!/bin/bash
# Publishes each set in sets/ and writes its formulae into Formula/: sets.sh
# A set's file is the source its formulae download: an asset of the release set-<name>-<version> in this
# repository, made by the first run that sees that version. A file changed under a version already released
# stops the run, since its formulae would no longer match the published checksum: raise the version.
# Needs gh with write access to this repository's releases. Prints the formulae written, one per line.
set -euo pipefail

HERE="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
ROOT="$(cd "$HERE/.." && pwd -P)"
REPOSITORY="php-io-extensions/homebrew-tap"
WORK="$(mktemp -d)"
trap 'rm -rf "$WORK"' EXIT

for file in "$ROOT"/sets/*; do
    set="$(basename "$file")"
    version="$(awk '$1 == "version" { print $2 }' "$file")"
    tag="set-$set-$version"
    sha256="$(shasum -a 256 "$file" | awk '{ print $1 }')"

    if gh release view "$tag" -R "$REPOSITORY" > /dev/null 2>&1; then
        gh release download "$tag" -R "$REPOSITORY" -p "$set" -D "$WORK/$tag" > /dev/null
        published="$(shasum -a 256 "$WORK/$tag/$set" | awk '{ print $1 }')"
        [ "$published" = "$sha256" ] \
            || { echo "sets/$set changed since $tag was released: raise its version" >&2; exit 1; }
    else
        gh release create "$tag" "$file" -R "$REPOSITORY" --title "$tag" \
            --notes "The $set set, version $version: the file its formulae install." >&2
    fi

    ruby "$HERE/sets.rb" "$file" "https://github.com/$REPOSITORY/releases/download/$tag/$set" "$sha256" "$ROOT/Formula"
done
