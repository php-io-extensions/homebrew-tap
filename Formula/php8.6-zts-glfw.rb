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
  url "https://github.com/php-io-extensions/glfw/archive/2c5a7320f586a97e74ed103c320d1b42ad2db453.tar.gz"
  version "0.12.1"
  sha256 "efa14f97ccaf71e60cf6b4a936b43919095393afcb613cd735a787edceebe5ed"
  license "MIT"

  bottle do
    root_url "https://github.com/php-io-extensions/homebrew-tap/releases/download/glfw-0.12.1"
    sha256 cellar: :any, arm64_sequoia: "8c4583373bfec307dc533578cdcedc315a0cbe849adb5c1f07e05a9e7a382442"
  end

  php_extension "glfw", series: "8.6", php: "shivammathur/php/php@8.6-zts", zts: true,
                priority: 30, configure: ["--enable-glfw"], requires: []

  depends_on "glfw"
end
