# typed: false
# frozen_string_literal: true

# Written by extensions/formula.rb from php-io-extensions/freetype. Not edited by hand.
# The tap's copy, beside this file. Homebrew also loads the copy of this file kept with the installed
# formula, which has none beside it: that one takes the published tap's.
abstract = File.expand_path("../Abstract/php-io-extension.rb", __dir__)
require File.exist?(abstract) ? abstract : Tap.fetch("php-io-extensions/tap").path.join("Abstract/php-io-extension").to_s

class Php86ZtsFreetype < PhpIoExtension
  desc "1:1 PHP bindings of FreeType 2: faces, sizes, SFNT tables, glyph loading and rendering, for PHP 8.6, thread safe (ZTS)"
  homepage "https://github.com/php-io-extensions/freetype"
  url "https://github.com/php-io-extensions/freetype/archive/0426134a1831f6782f91b1ee64656658ac9c2ff5.tar.gz"
  version "0.12.0"
  sha256 "0d8fa44f62ed10cf495735745d38af0486d00d5220ba4c9748be9bee921ccfcc"
  license "MIT"

  bottle do
    root_url "https://github.com/php-io-extensions/homebrew-tap/releases/download/freetype-0.12.0"
    sha256 cellar: :any, arm64_tahoe:   "777f37794a430e4a48c1f6e14f5576ed69fcac623f57f8b98735e6f6aef34e2f"
    sha256 cellar: :any, arm64_sequoia: "e4dce2379bdf457ce7a2abdbcbb615473a585551daa46d6b1d10f228cdc323ea"
  end

  php_extension "freetype", series: "8.6", php: "shivammathur/php/php@8.6-zts", zts: true,
                priority: 30, configure: ["--enable-freetype"], requires: []

  depends_on "freetype"
end
