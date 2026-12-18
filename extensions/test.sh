#!/bin/bash
# Runs an extension's own suite against its installed formulae, on each PHP of the series:
# test.sh <extension source folder> <major.minor>
# The folder is copied, so nothing is left in it.
set -euo pipefail

USAGE="usage: test.sh <extension source folder> <major.minor>"
SOURCE="${1:?$USAGE}"
PHP_SERIES="${2:?$USAGE}"

HERE="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
read -r SYSTEM_PHP ZTS_PHP < <(awk -v series="$PHP_SERIES" '$1 == series { print $2, $3 }' "$HERE/../php-series") \
    || { echo "$PHP_SERIES is not listed in $HERE/../php-series" >&2; exit 1; }
PHPS=("$(brew --prefix "$SYSTEM_PHP")/bin/php" "$(brew --prefix "$ZTS_PHP")/bin/php")

WORK="$(mktemp -d)"
trap 'rm -rf "$WORK"' EXIT
cp -R "$SOURCE/." "$WORK/"
rm -rf "$WORK/.git" "$WORK/vendor" "$WORK/composer.lock"
cd "$WORK"

command -v composer > /dev/null || brew install composer
"${PHPS[0]}" "$(command -v composer)" install --no-interaction --no-progress --quiet

for php in "${PHPS[@]}"; do
    echo "== $php tests"
    "$php" -d memory_limit=512M vendor/bin/pest --ci --colors=never
done
