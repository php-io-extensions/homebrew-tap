#!/usr/bin/env ruby
# frozen_string_literal: true

# Writes the two formulae of an extension for one PHP series from the extension's own files:
# formula.rb <source folder> <source url> <sha256 of that url> <major.minor> <Formula folder>
# Prints the extension's version, then the two formula names on one line.
#
# Read from composer.json: php-ext (name, priority, configure options), name, description, license, the
# ext-* entries of "require", which the PHP has to have compiled in, and extra.venusian.system.brew.build,
# the Homebrew formulae the build needs. The version is the PHP_<NAME>_VERSION of a header in the root folder.

require "json"

source, url, sha256, series, out = ARGV
abort "usage: formula.rb <source folder> <source url> <sha256> <major.minor> <Formula folder>" if out.nil?

here = File.expand_path(__dir__)
line = File.readlines(File.join(here, "..", "php-series")).map(&:split).find { |fields| fields[0] == series }
abort "#{series} is not listed in php-series" if line.nil?
_, system_php, zts_php = line

composer = JSON.parse(File.read(File.join(source, "composer.json")))
php_ext = composer.fetch("php-ext")
extension = php_ext.fetch("extension-name")
package = extension.tr("_", "-")
priority = php_ext.fetch("priority", 20)

version = Dir[File.join(source, "*.h")].sort.map do |header|
  File.read(header)[/^#define PHP_[A-Z0-9_]+_VERSION "([^"]+)"/, 1]
end.compact.first
abort "No PHP_*_VERSION in the headers of #{extension}" if version.nil?

configure = php_ext.fetch("configure-options", []).reject { |option| option["needs-value"] }
                   .map { |option| "--#{option["name"]}" }
requires = composer.fetch("require", {}).keys.select { |key| key.start_with?("ext-") }
                   .map { |key| key.sub("ext-", "").downcase }
build = composer.dig("extra", "venusian", "system", "brew", "build") || []

# Homebrew's own rule for the class a formula file has to define
class_name = lambda do |formula|
  formula.capitalize.gsub(/[-_.\s]([a-zA-Z0-9])/) { Regexp.last_match(1).upcase }.tr("+", "x")
end

formulae = [
  ["php#{series}-#{package}", system_php, false],
  ["php#{series}-zts-#{package}", zts_php, true],
]

formulae.each do |formula, php, zts|
  label = zts ? "#{series}, thread safe (ZTS)" : series
  lines = [
    "# typed: false",
    "# frozen_string_literal: true",
    "",
    "# Written by extensions/formula.rb from #{composer["name"]}. Not edited by hand.",
    "# Homebrew also loads the copy of this file kept with the installed formula, so the path starts at the tap",
    "require Tap.fetch(\"php-io-extensions/tap\").path.join(\"Abstract/php-io-extension\").to_s",
    "",
    "class #{class_name.call(formula)} < PhpIoExtension",
    "  desc #{"#{composer["description"]}, for PHP #{label}".inspect}",
    "  homepage \"https://github.com/#{composer["name"]}\"",
    "  url #{url.inspect}",
    "  version #{version.inspect}",
    "  sha256 #{sha256.inspect}",
    "  license #{composer["license"].inspect}",
    "",
    "  php_extension #{extension.inspect}, series: #{series.inspect}, php: #{php.inspect}, zts: #{zts},",
    "                priority: #{priority}, configure: #{configure.inspect}, requires: #{requires.inspect}",
  ]
  lines.concat(["", *build.map { |dependency| "  depends_on #{dependency.inspect} => :build" }]) unless build.empty?
  lines << "end"

  File.write(File.join(out, "#{formula}.rb"), "#{lines.join("\n")}\n")
end

puts version
puts formulae.map(&:first).join(" ")
