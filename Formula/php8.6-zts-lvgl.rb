# typed: false
# frozen_string_literal: true

# Written by extensions/formula.rb from php-io-extensions/lvgl. Not edited by hand.
# The tap's copy, beside this file. Homebrew also loads the copy of this file kept with the installed
# formula, which has none beside it: that one takes the published tap's.
abstract = File.expand_path("../Abstract/php-io-extension.rb", __dir__)
require File.exist?(abstract) ? abstract : Tap.fetch("php-io-extensions/tap").path.join("Abstract/php-io-extension").to_s

class Php86ZtsLvgl < PhpIoExtension
  desc "1:1 PHP bindings of LVGL 9.6.0, an embedded graphics library (displays with caller-owned buffers, flush callbacks and partial refresh, the software renderer's draw calls, vector graphics through its internal ThorVG, draw buffers, colors and the canvas widget), compiled into the extension, for PHP 8.6, thread safe (ZTS)"
  homepage "https://github.com/php-io-extensions/lvgl"
  url "https://github.com/php-io-extensions/lvgl/archive/4154f5fda828d4aa7a57247d3ab4e13a837ba909.tar.gz"
  version "0.12.1"
  sha256 "281899dd58cd66af2f16865a5c9ef777e33442b36e1662617d4df93a3136f0d4"
  license "MIT"

  bottle do
    root_url "https://github.com/php-io-extensions/homebrew-tap/releases/download/lvgl-0.12.1"
    sha256 cellar: :any, arm64_sequoia: "96ceb08d536a4e20747f03a6642ad39309290519bf55711afecb445fade25271"
  end

  php_extension "lvgl", series: "8.6", php: "shivammathur/php/php@8.6-zts", zts: true,
                priority: 30, configure: ["--enable-lvgl"], requires: []

  depends_on "freetype"
  depends_on "jpeg-turbo"
  depends_on "libpng"
end
