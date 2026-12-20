#!/bin/bash
# Runs an extension's own suite against its installed formulae, on each PHP of the series it supports:
# test.sh <extension source folder> <major.minor>
# The folder is copied, so nothing is left in it. A suite is Pest when composer.json requires it for
# development, and otherwise the .phpt files under tests/, run by the run-tests.php of the PHP under test.
set -euo pipefail

USAGE="usage: test.sh <extension source folder> <major.minor>"
SOURCE="${1:?$USAGE}"
PHP_SERIES="${2:?$USAGE}"

HERE="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
read -r SYSTEM_PHP ZTS_PHP < <(awk -v series="$PHP_SERIES" '$1 == series { print $2, $3 }' "$HERE/../php-series") \
    || { echo "$PHP_SERIES is not listed in $HERE/../php-series" >&2; exit 1; }

# supports: "nts zts", or the one composer.json leaves, such as "zts" for parallel
SUPPORTS="$(ruby -rjson -e '
    ext = JSON.parse(File.read(ARGV[0])).fetch("php-ext")
    print [("nts" if ext.fetch("support-nts", true)), ("zts" if ext.fetch("support-zts", true))].compact.join(" ")
' "$SOURCE/composer.json")"
PEST="$(ruby -rjson -e 'print JSON.parse(File.read(ARGV[0])).fetch("require-dev", {}).key?("pestphp/pest") ? "yes" : "no"' "$SOURCE/composer.json")"
PHPS=()
[[ " $SUPPORTS " != *" nts "* ]] || PHPS+=("$(brew --prefix "$SYSTEM_PHP")/bin/php")
[[ " $SUPPORTS " != *" zts "* ]] || PHPS+=("$(brew --prefix "$ZTS_PHP")/bin/php")

WORK="$(mktemp -d)"
trap 'rm -rf "$WORK"' EXIT
cp -R "$SOURCE/." "$WORK/"
rm -rf "$WORK/.git" "$WORK/vendor" "$WORK/composer.lock"
cd "$WORK"

for php in "${PHPS[@]}"; do
    "$HERE/test-dependencies.sh" "$php"
done

if [ "$PEST" = no ]; then
    find tests -name '*.phpt' | grep -q . || { echo "$SOURCE has neither a Pest suite nor .phpt tests" >&2; exit 1; }
    for php in "${PHPS[@]}"; do
        echo "== $php tests"
        # -P runs each test on this PHP, with the extension loaded from the .ini the formula wrote
        NO_INTERACTION=1 "$php" -d memory_limit=512M "$(dirname "$php")/../lib/php/build/run-tests.php" -P -q --show-diff tests
    done
    exit 0
fi

command -v composer > /dev/null || brew install composer
"${PHPS[0]}" "$(command -v composer)" install --no-interaction --no-progress --quiet

for php in "${PHPS[@]}"; do
    echo "== $php tests"
    # Composer resolved the suite on the first PHP. Check version constraints on both.
    "$php" "$(command -v composer)" check-platform-reqs --no-interaction --quiet
    "$php" -d memory_limit=512M vendor/bin/pest --ci --colors=never
done
