# typed: false
# frozen_string_literal: true

# Written by extensions/formula.rb from krakjoe/parallel. Not edited by hand.
# The tap's copy, beside this file. Homebrew also loads the copy of this file kept with the installed
# formula, which has none beside it: that one takes the published tap's.
abstract = File.expand_path("../Abstract/php-io-extension.rb", __dir__)
require File.exist?(abstract) ? abstract : Tap.fetch("php-io-extensions/tap").path.join("Abstract/php-io-extension").to_s

class Php85ZtsParallel < PhpIoExtension
  desc "A succinct parallel concurrency API for PHP 8, for PHP 8.5, thread safe (ZTS)"
  homepage "https://github.com/krakjoe/parallel"
  url "https://github.com/krakjoe/parallel/archive/42d29ef42f99992d21d270e47a86b39ef5e9d660.tar.gz"
  version "1.2.16"
  sha256 "a6bed8d7df73f2ebfa6080e703f096ee464231af0601652cf28b11e4f967dd07"
  license "PHP-3.01"

  bottle do
    root_url "https://github.com/php-io-extensions/homebrew-tap/releases/download/parallel-1.2.16"
    sha256 cellar: :any_skip_relocation, arm64_tahoe:   "c2d2c887a2e8d2324caa00ba2fad2a6530873b5064b057861a1ccdf373977d43"
    sha256 cellar: :any_skip_relocation, arm64_sequoia: "183ad6b5c56af4ac75db294872517f5146cef78db8f06c4034654736ae1c381d"
  end

  php_extension "parallel", series: "8.5", php: "shivammathur/php/php@8.5-zts", zts: true,
                priority: 20, configure: ["--enable-parallel"], requires: []
end
