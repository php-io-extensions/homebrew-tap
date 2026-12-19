# typed: false
# frozen_string_literal: true

# Written by extensions/formula.rb from krakjoe/parallel. Not edited by hand.
# The tap's copy, beside this file. Homebrew also loads the copy of this file kept with the installed
# formula, which has none beside it: that one takes the published tap's.
abstract = File.expand_path("../Abstract/php-io-extension.rb", __dir__)
require File.exist?(abstract) ? abstract : Tap.fetch("php-io-extensions/tap").path.join("Abstract/php-io-extension").to_s

class Php86ZtsParallel < PhpIoExtension
  desc "A succinct parallel concurrency API for PHP 8, for PHP 8.6, thread safe (ZTS)"
  homepage "https://github.com/krakjoe/parallel"
  url "https://github.com/krakjoe/parallel/archive/42d29ef42f99992d21d270e47a86b39ef5e9d660.tar.gz"
  version "1.2.16"
  sha256 "a6bed8d7df73f2ebfa6080e703f096ee464231af0601652cf28b11e4f967dd07"
  license "PHP-3.01"

  bottle do
    root_url "https://github.com/php-io-extensions/homebrew-tap/releases/download/parallel-1.2.16"
    sha256 cellar: :any_skip_relocation, arm64_tahoe:   "19f4d35363a2fcb5ec9e7cfd5b6a52396609b0ba63b56cc9a14a9a3ace33fea7"
    sha256 cellar: :any_skip_relocation, arm64_sequoia: "7c6c92bf947b6d6705330930755f8f8f8f46ab20606b709072297da8775807ae"
  end

  php_extension "parallel", series: "8.6", php: "shivammathur/php/php@8.6-zts", zts: true,
                priority: 20, configure: ["--enable-parallel"], requires: []
end
