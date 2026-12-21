# typed: false
# frozen_string_literal: true

# Written by extensions/formula.rb from php-io-extensions/glfw. Not edited by hand.
# The tap's copy, beside this file. Homebrew also loads the copy of this file kept with the installed
# formula, which has none beside it: that one takes the published tap's.
abstract = File.expand_path("../Abstract/php-io-extension.rb", __dir__)
require File.exist?(abstract) ? abstract : Tap.fetch("php-io-extensions/tap").path.join("Abstract/php-io-extension").to_s

class Php84Glfw < PhpIoExtension
  desc "1:1 PHP bindings of GLFW 3.4 for staged windows: monitors and video modes, windows, hints, attributes and callbacks, events, contexts, Vulkan surfaces and native handles, for PHP 8.4"
  homepage "https://github.com/php-io-extensions/glfw"
  url "https://github.com/php-io-extensions/glfw/archive/a2f412ae240aeb19dae746602af96a0680d615ee.tar.gz"
  version "0.12.0"
  sha256 "1ce654442e33aae8d98da6bb54cb31fb7c14d1859023d873fedf712569c4ced9"
  license "MIT"

  bottle do
    root_url "https://github.com/php-io-extensions/homebrew-tap/releases/download/glfw-0.12.0"
    sha256 cellar: :any, arm64_tahoe:   "ab0ff8e281ea2f2508a44cf6b7f393062f5778b63b51e73aab989e39ed076cdc"
    sha256 cellar: :any, arm64_sequoia: "def4a2cbe8dc00e7a4743ca835190407b7df6f46fd4e861098d66d262422a9cc"
  end

  php_extension "glfw", series: "8.4", php: "php@8.4", zts: false,
                priority: 30, configure: ["--enable-glfw"], requires: []

  depends_on "glfw"
end
