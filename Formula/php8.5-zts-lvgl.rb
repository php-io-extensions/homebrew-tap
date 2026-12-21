# typed: false
# frozen_string_literal: true

# Written by extensions/formula.rb from php-io-extensions/lvgl. Not edited by hand.
# The tap's copy, beside this file. Homebrew also loads the copy of this file kept with the installed
# formula, which has none beside it: that one takes the published tap's.
abstract = File.expand_path("../Abstract/php-io-extension.rb", __dir__)
require File.exist?(abstract) ? abstract : Tap.fetch("php-io-extensions/tap").path.join("Abstract/php-io-extension").to_s

class Php85ZtsLvgl < PhpIoExtension
  desc "1:1 PHP bindings of LVGL 9.6.0, an embedded graphics library (displays with caller-owned buffers, flush callbacks and partial refresh, the software renderer's draw calls, vector graphics through its internal ThorVG, draw buffers, colors and the canvas widget), compiled into the extension, for PHP 8.5, thread safe (ZTS)"
  homepage "https://github.com/php-io-extensions/lvgl"
  url "https://github.com/php-io-extensions/lvgl/archive/6df2fb96464696a431bdcdd986caa99450ae7750.tar.gz"
  version "0.12.0"
  sha256 "3b94efc360d497a105495c9d091044eba9f296eba35cabbff962757313c5ee60"
  license "MIT"

  bottle do
    root_url "https://github.com/php-io-extensions/homebrew-tap/releases/download/lvgl-0.12.0"
    sha256 cellar: :any, arm64_tahoe:   "354d2b31040e373851416dd2535b527f53abb62b1070e983c1f332174272ed27"
    sha256 cellar: :any, arm64_sequoia: "9716002c7b09cd27e20568a8aef0f8262961addb35a85938da0140f38a0b0825"
  end

  php_extension "lvgl", series: "8.5", php: "shivammathur/php/php@8.5-zts", zts: true,
                priority: 30, configure: ["--enable-lvgl"], requires: []

  depends_on "freetype"
  depends_on "jpeg-turbo"
  depends_on "libpng"
end
