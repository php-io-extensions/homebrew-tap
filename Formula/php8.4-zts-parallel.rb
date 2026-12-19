# typed: false
# frozen_string_literal: true

# Written by extensions/formula.rb from krakjoe/parallel. Not edited by hand.
# The tap's copy, beside this file. Homebrew also loads the copy of this file kept with the installed
# formula, which has none beside it: that one takes the published tap's.
abstract = File.expand_path("../Abstract/php-io-extension.rb", __dir__)
require File.exist?(abstract) ? abstract : Tap.fetch("php-io-extensions/tap").path.join("Abstract/php-io-extension").to_s

class Php84ZtsParallel < PhpIoExtension
  desc "A succinct parallel concurrency API for PHP 8, for PHP 8.4, thread safe (ZTS)"
  homepage "https://github.com/krakjoe/parallel"
  url "https://github.com/krakjoe/parallel/archive/42d29ef42f99992d21d270e47a86b39ef5e9d660.tar.gz"
  version "1.2.16"
  sha256 "a6bed8d7df73f2ebfa6080e703f096ee464231af0601652cf28b11e4f967dd07"
  license "PHP-3.01"

  bottle do
    root_url "https://github.com/php-io-extensions/homebrew-tap/releases/download/parallel-1.2.16"
    sha256 cellar: :any_skip_relocation, arm64_tahoe:   "7843d4bfdbfee789bbb6ad51d5b7fd8d74a805e9f0ae96b65a58b27dcaf83eb1"
    sha256 cellar: :any_skip_relocation, arm64_sequoia: "21fa0351c7d0831e876e371a9948803943aa045389e9efb3837182735ae32f8a"
  end

  php_extension "parallel", series: "8.4", php: "shivammathur/php/php@8.4-zts", zts: true,
                priority: 20, configure: ["--enable-parallel"], requires: []
end
