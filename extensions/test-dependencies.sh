#!/bin/bash
# Run in the extension checkout, with the PHP that will run its suite.
set -euo pipefail
php="${1:?usage: test-dependencies.sh <php binary>}"

# Match formula.rb's spelling of extension names. Composer replaces spaces in
# loaded module names (such as Zend OPcache) with hyphens.
missing_formulae() {
    "$php" -d display_errors=stderr -r '
        $composer = json_decode(file_get_contents("composer.json"), true, 512, JSON_THROW_ON_ERROR);
        $loaded = array_map(fn ($name) => str_replace(" ", "-", strtolower($name)), get_loaded_extensions());
        $prefix = "php" . PHP_MAJOR_VERSION . "." . PHP_MINOR_VERSION . (PHP_ZTS ? "-zts-" : "-");
        foreach (array_keys($composer["require-dev"] ?? []) as $package) {
            if (!str_starts_with($package, "ext-")) continue;
            $name = substr($package, 4);
            if (!preg_match("/^[a-z0-9][a-z0-9._-]*$/D", $name)) {
                throw new InvalidArgumentException("Invalid extension requirement: $package");
            }
            if (!in_array($name, $loaded, true)) {
                echo $prefix, str_replace("_", "-", $name), PHP_EOL;
            }
        }
    '
}

missing="$(missing_formulae)"
[ -n "$missing" ] || exit 0
while IFS= read -r formula; do
    echo "== $php test dependency: $formula"
    brew install --force-bottle "php-io-extensions/tap/$formula" < /dev/null
done <<< "$missing"

# A bottle is useful only if this PHP picks up its .ini, including for PHPT suites.
missing="$(missing_formulae)"
[ -z "$missing" ] || { echo "$php still cannot load test dependencies: $missing" >&2; exit 1; }
