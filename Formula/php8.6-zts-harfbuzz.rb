# typed: false
# frozen_string_literal: true

# Written by extensions/formula.rb from php-io-extensions/harfbuzz. Not edited by hand.
# The tap's copy, beside this file. Homebrew also loads the copy of this file kept with the installed
# formula, which has none beside it: that one takes the published tap's.
abstract = File.expand_path("../Abstract/php-io-extension.rb", __dir__)
require File.exist?(abstract) ? abstract : Tap.fetch("php-io-extensions/tap").path.join("Abstract/php-io-extension").to_s

class Php86ZtsHarfbuzz < PhpIoExtension
  desc "1:1 PHP bindings of HarfBuzz: text shaping into positioned glyphs, with HarfBuzz's own font loading, hb-ft over ext-freetype faces when it is loaded, and glyphs encoded for a graphics card to draw. HarfBuzz 15.2.0 is compiled in, for PHP 8.6, thread safe (ZTS)"
  homepage "https://github.com/php-io-extensions/harfbuzz"
  url "https://github.com/php-io-extensions/harfbuzz/archive/7961c1839bfbe2f828c91c3b9e29cb6ec76656a0.tar.gz"
  version "0.12.0"
  sha256 "eac8c77e4f7a314c13a52be30913e1f207a2d92b4c4aa53a33ab045cd2c0fef8"
  license "MIT"

  bottle do
    root_url "https://github.com/php-io-extensions/homebrew-tap/releases/download/harfbuzz-0.12.0"
    sha256 cellar: :any, arm64_sequoia: "46847398cdb30460a36fa7f5dafece5cf732500bd0153552e9e6f36442eaa290"
  end

  php_extension "harfbuzz", series: "8.6", php: "shivammathur/php/php@8.6-zts", zts: true,
                priority: 40, configure: ["--enable-harfbuzz"], requires: []

  depends_on "cairo"
  depends_on "freetype"
end
