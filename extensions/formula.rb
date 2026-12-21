#!/usr/bin/env ruby
# frozen_string_literal: true

# Writes the formulae of an extension for one PHP series from the extension's own files, one for each PHP it supports:
# formula.rb <source folder> <source url> <sha256 of that url> <major.minor> <Formula folder> [<run-time formulae>]
# Prints the extension's version, then the formula names on one line, then the extension's name.
# REPOSITORY in the environment names the GitHub repository of the source, for the homepage, when it is not
# composer.json's "name".
#
# The run-time formulae, separated by spaces, are the Homebrew libraries the built module links. extensions/build.sh
# finds them in a first build. extra.venusian.system.brew.runtime also declares dependencies loaded by a driver.
#
# Read from composer.json: php-ext (name, priority, the switch that turns the extension on, and whether it
# supports NTS and ZTS PHP), name, description, license, the
# ext-* entries of "require", which the PHP has to have compiled in, and extra.venusian.system.brew.build,
# the Homebrew formulae the build needs. The version is the PHP_<NAME>_VERSION of a header in the root folder.

require "json"

source, url, sha256, series, out, linked = ARGV
abort "usage: formula.rb <source folder> <source url> <sha256> <major.minor> <Formula folder> [<run-time formulae>]" if out.nil?
runtime = linked.to_s.split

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
  File.read(header)[/^#\s*define PHP_[A-Z0-9_]+_VERSION "([^"]+)"/, 1]
end.compact.first
abort "No PHP_*_VERSION in the headers of #{extension}" if version.nil?

# Only the switch named after the extension is given, the way PIE builds it when asked for nothing more.
# The others a composer.json lists are choices for a developer, such as parallel's sanitizer builds.
switches = [extension, package].flat_map { |name| ["enable-#{name}", "with-#{name}"] }
configure = php_ext.fetch("configure-options", [])
                   .select { |option| !option["needs-value"] && switches.include?(option["name"]) }
                   .map { |option| "--#{option["name"]}" }
requires = composer.fetch("require", {}).keys.select { |key| key.start_with?("ext-") }
                   .map { |key| key.sub("ext-", "").downcase }
# Drivers loaded dynamically do not appear in otool's list of linked libraries.
runtime |= composer.dig("extra", "venusian", "system", "brew", "runtime") || []
build = (composer.dig("extra", "venusian", "system", "brew", "build") || []) - runtime

# Homebrew's own rule for the class a formula file has to define
class_name = lambda do |formula|
  formula.capitalize.gsub(/[-_.\s]([a-zA-Z0-9])/) { Regexp.last_match(1).upcase }.tr("+", "x")
end

# A PHP the extension does not support gets no formula. parallel, for one, refuses to build without ZTS.
formulae = [
  ["php#{series}-#{package}", system_php, false],
  ["php#{series}-zts-#{package}", zts_php, true],
].select { |_, _, zts| php_ext.fetch(zts ? "support-zts" : "support-nts", true) }
abort "#{extension} supports neither Homebrew's PHP nor the thread-safe PHP" if formulae.empty?
repository = ENV.fetch("REPOSITORY", "").empty? ? composer["name"] : ENV.fetch("REPOSITORY")

formulae.each do |formula, php, zts|
  label = zts ? "#{series}, thread safe (ZTS)" : series
  lines = [
    "# typed: false",
    "# frozen_string_literal: true",
    "",
    "# Written by extensions/formula.rb from #{repository}. Not edited by hand.",
    "# The tap's copy, beside this file. Homebrew also loads the copy of this file kept with the installed",
    "# formula, which has none beside it: that one takes the published tap's.",
    "abstract = File.expand_path(\"../Abstract/php-io-extension.rb\", __dir__)",
    "require File.exist?(abstract) ? abstract : Tap.fetch(\"php-io-extensions/tap\").path.join(\"Abstract/php-io-extension\").to_s",
    "",
    "class #{class_name.call(formula)} < PhpIoExtension",
    "  desc #{"#{composer["description"]}, for PHP #{label}".inspect}",
    "  homepage \"https://github.com/#{repository}\"",
    "  url #{url.inspect}",
    "  version #{version.inspect}",
    "  sha256 #{sha256.inspect}",
    "  license #{composer["license"].inspect}",
    "",
    "  php_extension #{extension.inspect}, series: #{series.inspect}, php: #{php.inspect}, zts: #{zts},",
    "                priority: #{priority}, configure: #{configure.inspect}, requires: #{requires.inspect}",
  ]
  lines.concat(["", *build.map { |dependency| "  depends_on #{dependency.inspect} => :build" }]) unless build.empty?
  lines.concat(["", *runtime.map { |dependency| "  depends_on #{dependency.inspect}" }]) unless runtime.empty?
  lines << "end"

  File.write(File.join(out, "#{formula}.rb"), "#{lines.join("\n")}\n")
end

puts version
puts formulae.map(&:first).join(" ")
puts extension
