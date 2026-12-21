# typed: false
# frozen_string_literal: true

# Written by extensions/formula.rb from php-io-extensions/glfw. Not edited by hand.
# The tap's copy, beside this file. Homebrew also loads the copy of this file kept with the installed
# formula, which has none beside it: that one takes the published tap's.
abstract = File.expand_path("../Abstract/php-io-extension.rb", __dir__)
require File.exist?(abstract) ? abstract : Tap.fetch("php-io-extensions/tap").path.join("Abstract/php-io-extension").to_s

class Php86ZtsGlfw < PhpIoExtension
  desc "1:1 PHP bindings of GLFW 3.4 for staged windows: monitors and video modes, windows, hints, attributes and callbacks, events, contexts, Vulkan surfaces and native handles, for PHP 8.6, thread safe (ZTS)"
  homepage "https://github.com/php-io-extensions/glfw"
  url "https://github.com/php-io-extensions/glfw/archive/a2f412ae240aeb19dae746602af96a0680d615ee.tar.gz"
  version "0.12.0"
  sha256 "1ce654442e33aae8d98da6bb54cb31fb7c14d1859023d873fedf712569c4ced9"
  license "MIT"

  bottle do
    root_url "https://github.com/php-io-extensions/homebrew-tap/releases/download/glfw-0.12.0"
    sha256 cellar: :any, arm64_tahoe:   "c936d144b4ac21d317fa4226067ea022a7d172a0a26ed09a6a20f24fd9ec6be3"
    sha256 cellar: :any, arm64_sequoia: "dfdf69eda9649026f4f5481f478a2c9aa5b158897930701b0c8bbbdc71abb13f"
  end

  php_extension "glfw", series: "8.6", php: "shivammathur/php/php@8.6-zts", zts: true,
                priority: 30, configure: ["--enable-glfw"], requires: []

  depends_on "glfw"
end
