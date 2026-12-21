# typed: false
# frozen_string_literal: true

# Written by extensions/formula.rb from php-io-extensions/freetype. Not edited by hand.
# The tap's copy, beside this file. Homebrew also loads the copy of this file kept with the installed
# formula, which has none beside it: that one takes the published tap's.
abstract = File.expand_path("../Abstract/php-io-extension.rb", __dir__)
require File.exist?(abstract) ? abstract : Tap.fetch("php-io-extensions/tap").path.join("Abstract/php-io-extension").to_s

class Php85ZtsFreetype < PhpIoExtension
  desc "1:1 PHP bindings of FreeType 2: faces, sizes, SFNT tables, glyph loading and rendering, for PHP 8.5, thread safe (ZTS)"
  homepage "https://github.com/php-io-extensions/freetype"
  url "https://github.com/php-io-extensions/freetype/archive/0426134a1831f6782f91b1ee64656658ac9c2ff5.tar.gz"
  version "0.12.0"
  sha256 "0d8fa44f62ed10cf495735745d38af0486d00d5220ba4c9748be9bee921ccfcc"
  license "MIT"

  bottle do
    root_url "https://github.com/php-io-extensions/homebrew-tap/releases/download/freetype-0.12.0"
    sha256 cellar: :any, arm64_tahoe:   "9d82f1293246202c6925a0a8b0001904f7166d1ee8765794a8abd84ee60d8ac2"
    sha256 cellar: :any, arm64_sequoia: "eff1b9762b42e7e127d3146fe5fff9e4f67c27853febe7d32424212b623dee91"
  end

  php_extension "freetype", series: "8.5", php: "shivammathur/php/php@8.5-zts", zts: true,
                priority: 30, configure: ["--enable-freetype"], requires: []

  depends_on "freetype"
end
