# typed: false
# frozen_string_literal: true

# Written by extensions/formula.rb from php-io-extensions/glfw. Not edited by hand.
# The tap's copy, beside this file. Homebrew also loads the copy of this file kept with the installed
# formula, which has none beside it: that one takes the published tap's.
abstract = File.expand_path("../Abstract/php-io-extension.rb", __dir__)
require File.exist?(abstract) ? abstract : Tap.fetch("php-io-extensions/tap").path.join("Abstract/php-io-extension").to_s

class Php85ZtsGlfw < PhpIoExtension
  desc "1:1 PHP bindings of GLFW 3.4 for staged windows: monitors and video modes, windows, hints, attributes and callbacks, events, contexts, Vulkan surfaces and native handles, for PHP 8.5, thread safe (ZTS)"
  homepage "https://github.com/php-io-extensions/glfw"
  url "https://github.com/php-io-extensions/glfw/archive/a2f412ae240aeb19dae746602af96a0680d615ee.tar.gz"
  version "0.12.0"
  sha256 "1ce654442e33aae8d98da6bb54cb31fb7c14d1859023d873fedf712569c4ced9"
  license "MIT"

  bottle do
    root_url "https://github.com/php-io-extensions/homebrew-tap/releases/download/glfw-0.12.0"
    sha256 cellar: :any, arm64_tahoe:   "ad0775af6439df3f4ad9ffd3fdac9c3a902b127dae7bce2db5b2f54359a2c59a"
    sha256 cellar: :any, arm64_sequoia: "b1e83b6a699f4d04d0de361973d4e102a6d0bf66ca0e3110aae52e13e9eb6aee"
  end

  php_extension "glfw", series: "8.5", php: "shivammathur/php/php@8.5-zts", zts: true,
                priority: 30, configure: ["--enable-glfw"], requires: []

  depends_on "glfw"
end
