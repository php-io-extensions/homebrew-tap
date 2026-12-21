# typed: false
# frozen_string_literal: true

# Written by extensions/formula.rb from php-io-extensions/cairo. Not edited by hand.
# The tap's copy, beside this file. Homebrew also loads the copy of this file kept with the installed
# formula, which has none beside it: that one takes the published tap's.
abstract = File.expand_path("../Abstract/php-io-extension.rb", __dir__)
require File.exist?(abstract) ? abstract : Tap.fetch("php-io-extensions/tap").path.join("Abstract/php-io-extension").to_s

class Php86Cairo < PhpIoExtension
  desc "1:1 PHP bindings for the system cairo graphics library (1.18.0 or newer), for PHP 8.6"
  homepage "https://github.com/php-io-extensions/cairo"
  url "https://github.com/php-io-extensions/cairo/archive/7fff2b4cff0ed7ceae2d9e35b361755c297f7f87.tar.gz"
  version "0.12.0"
  sha256 "ced5711aa444ed768ef78fa0a58169b14cc5d798a20b198a581424a6f7a8ce08"
  license "MIT AND (LGPL-2.1-only OR MPL-1.1)"

  bottle do
    root_url "https://github.com/php-io-extensions/homebrew-tap/releases/download/cairo-0.12.0"
    sha256 cellar: :any, arm64_tahoe:   "f978863466844fddbcf5119f5225cf3853a727d3061cecdce6d3e398f80748ed"
    sha256 cellar: :any, arm64_sequoia: "9028540b9733960fbee34e4c5c1e3aa86d2330175e1cdcd78654b917f25ddc67"
  end

  php_extension "cairo", series: "8.6", php: "php", zts: false,
                priority: 30, configure: ["--enable-cairo"], requires: []

  depends_on "cairo"
  depends_on "freetype"
  depends_on "libpng"
end
