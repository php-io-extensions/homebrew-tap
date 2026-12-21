# typed: false
# frozen_string_literal: true

# Written by extensions/formula.rb from php-io-extensions/pango. Not edited by hand.
# The tap's copy, beside this file. Homebrew also loads the copy of this file kept with the installed
# formula, which has none beside it: that one takes the published tap's.
abstract = File.expand_path("../Abstract/php-io-extension.rb", __dir__)
require File.exist?(abstract) ? abstract : Tap.fetch("php-io-extensions/tap").path.join("Abstract/php-io-extension").to_s

class Php86Pango < PhpIoExtension
  desc "1:1 PHP bindings of Pango: font maps, contexts, fonts, layouts, glyph strings, attributes and pangocairo drawing; cairo, fontconfig and HarfBuzz objects cross as addresses, for PHP 8.6"
  homepage "https://github.com/php-io-extensions/pango"
  url "https://github.com/php-io-extensions/pango/archive/4b4211589ba9251e9f509f284f662f9bc5fbca6d.tar.gz"
  version "0.12.0"
  sha256 "596a2ff630f1d835052af226ae50cb524749fee9cdd949ca5c1cdd1e34cb6bef"
  license "MIT"

  bottle do
    root_url "https://github.com/php-io-extensions/homebrew-tap/releases/download/pango-0.12.0"
    sha256 cellar: :any, arm64_tahoe:   "959fbaec2395fbc2829c2777cf2305d3354c7e6a366276db833ebba5c91ead1d"
    sha256 cellar: :any, arm64_sequoia: "f0730f0c10f564a20507ba5b8491c1e7f62b287e4a63147240c914d2208cc22f"
  end

  php_extension "pango", series: "8.6", php: "php", zts: false,
                priority: 40, configure: ["--enable-pango"], requires: []

  depends_on "cairo"
  depends_on "fontconfig"
  depends_on "freetype"
  depends_on "gettext"
  depends_on "glib"
  depends_on "harfbuzz"
  depends_on "pango"
end
