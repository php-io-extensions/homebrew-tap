#!/usr/bin/env ruby
# frozen_string_literal: true

# Writes the set formulae of one set: sets.rb <set file> <url> <sha256> <Formula folder> [<tap>]
# For each PHP series in php-series, php<series>-<set> and php<series>-zts-<set>: formulae that install the
# set's file and depend on the extension formulae it lists. The url is where that file is published, with
# its sha256. A set formula is written only where every extension it lists has a formula in the folder, so it
# never depends on one the tap does not have; a set left out says which formulae it is missing.
# The tap is the one the dependencies are named in, php-io-extensions/tap when not given.
# Prints the names of the formulae written, one per line.

set_file, url, sha256, out, tap = ARGV
abort "usage: sets.rb <set file> <url> <sha256> <Formula folder> [<tap>]" if out.nil?
tap ||= "php-io-extensions/tap"

here = File.expand_path(__dir__)
set = File.basename(set_file)
fields = File.readlines(set_file).reject { |line| line.start_with?("#") || line.strip.empty? }
             .to_h { |line| line.strip.split(/\s+/, 2) }
version = fields.fetch("version")
summary = fields.fetch("summary")

# "parallel kqueue posi" as "parallel, kqueue and posi"
listed = lambda do |words|
  words.length == 1 ? words.first : "#{words[0..-2].join(", ")} and #{words.last}"
end

# Homebrew's own rule for the class a formula file has to define
class_name = lambda do |formula|
  formula.capitalize.gsub(/[-_.\s]([a-zA-Z0-9])/) { Regexp.last_match(1).upcase }.tr("+", "x")
end

File.readlines(File.join(here, "..", "php-series")).map(&:split).each do |series, system_php, zts_php|
  [[false, system_php], [true, zts_php]].each do |zts, php|
    members = fields.fetch(zts ? "zts" : "nts", "").split
    next if members.empty?

    prefix = zts ? "php#{series}-zts" : "php#{series}"
    formula = "#{prefix}-#{set}"
    label = zts ? "PHP #{series}, thread safe (ZTS)" : "PHP #{series}"
    depends = members.map { |extension| "#{prefix}-#{extension.tr("_", "-")}" }

    missing = depends.reject { |name| File.exist?(File.join(out, "#{name}.rb")) }
    unless missing.empty?
      warn "#{formula} is not written: the tap has no #{missing.join(", ")}"
      next
    end

    lines = [
      "# typed: false",
      "# frozen_string_literal: true",
      "",
      "# Written by repo/sets.rb from sets/#{set}. Not edited by hand.",
      "class #{class_name.call(formula)} < Formula",
      "  desc #{"#{summary}, for #{label}".inspect}",
      "  homepage \"https://github.com/php-io-extensions/homebrew-tap\"",
      "  url #{url.inspect}",
      "  version #{version.inspect}",
      "  sha256 #{sha256.inspect}",
      "",
      "  depends_on :macos",
      # The thread-safe PHP comes with each extension. Homebrew's PHP is chosen by the user, as with each extension.
      *(zts ? [] : ["  depends_on #{php.inspect} => :test"]),
      *depends.map { |name| "  depends_on #{"#{tap}/#{name}".inspect}" },
      "",
      "  def install",
      "    # A formula has to install something: the list it was made from",
      "    prefix.install #{set.inspect}",
      "  end",
      "",
      "  test do",
      "    modules = shell_output(\"\#{Formula[#{php.inspect}].opt_bin}/php -m\")",
      "    #{members.inspect}.each { |extension| assert_match(/^\#{extension}$/i, modules) }",
      "  end",
      "end",
    ]
    File.write(File.join(out, "#{formula}.rb"), "#{lines.join("\n")}\n")
    puts formula
    warn "#{formula} #{version}: #{listed.call(members)}"
  end
end
