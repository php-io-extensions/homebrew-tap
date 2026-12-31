# typed: false
# frozen_string_literal: true

# Written by extensions/formula.rb from php-io-extensions/pango. Not edited by hand.
# The tap's copy, beside this file. Homebrew also loads the copy of this file kept with the installed
# formula, which has none beside it: that one takes the published tap's.
abstract = File.expand_path("../Abstract/php-io-extension.rb", __dir__)
require File.exist?(abstract) ? abstract : Tap.fetch("php-io-extensions/tap").path.join("Abstract/php-io-extension").to_s

class Php84ZtsPango < PhpIoExtension
  desc "1:1 PHP bindings of Pango: font maps, contexts, fonts, layouts, glyph strings, attributes and pangocairo drawing; cairo, fontconfig and HarfBuzz objects cross as addresses, for PHP 8.4, thread safe (ZTS)"
  homepage "https://github.com/php-io-extensions/pango"
  url "https://github.com/php-io-extensions/pango/archive/ddd223f54a0176be83c9f17f03add3f191f44663.tar.gz"
  version "0.12.1"
  sha256 "51ba3aa4744c58033c1dc9e3a119a3a29b8ba5fb2be9c7d51699f8c45f693804"
  license "MIT"

  bottle do
    root_url "https://github.com/php-io-extensions/homebrew-tap/releases/download/pango-0.12.1"
    sha256 cellar: :any, arm64_sequoia: "dcccb923dc5d9d5f0f8ff49ccdfff46c00e633ad58c800a118c19bf5c6c518da"
  end

  php_extension "pango", series: "8.4", php: "shivammathur/php/php@8.4-zts", zts: true,
                priority: 40, configure: ["--enable-pango"], requires: []

  depends_on "cairo"
  depends_on "fontconfig"
  depends_on "freetype"
  depends_on "gettext"
  depends_on "glib"
  depends_on "harfbuzz"
  depends_on "pango"
end
