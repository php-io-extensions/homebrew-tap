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
  url "https://github.com/php-io-extensions/lvgl/archive/6df2fb96464696a431bdcdd986caa99450ae7750.tar.gz"
  version "0.12.0"
  sha256 "3b94efc360d497a105495c9d091044eba9f296eba35cabbff962757313c5ee60"
  license "MIT"

  bottle do
    root_url "https://github.com/php-io-extensions/homebrew-tap/releases/download/lvgl-0.12.0"
    sha256 cellar: :any, arm64_tahoe:   "0114ee84ddc2a633b5dbcc31e35b89c2ec70b6052d465c051027497595942b7b"
    sha256 cellar: :any, arm64_sequoia: "96400b397dc77b7cd0e55295332ef8e14cdc56f2355d8b541fd4d24afca3c5b0"
  end

  php_extension "lvgl", series: "8.6", php: "shivammathur/php/php@8.6-zts", zts: true,
                priority: 30, configure: ["--enable-lvgl"], requires: []

  depends_on "freetype"
  depends_on "jpeg-turbo"
  depends_on "libpng"
end
