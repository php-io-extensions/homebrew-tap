# typed: false
# frozen_string_literal: true

# Written by extensions/formula.rb from php-io-extensions/glfw. Not edited by hand.
# The tap's copy, beside this file. Homebrew also loads the copy of this file kept with the installed
# formula, which has none beside it: that one takes the published tap's.
abstract = File.expand_path("../Abstract/php-io-extension.rb", __dir__)
require File.exist?(abstract) ? abstract : Tap.fetch("php-io-extensions/tap").path.join("Abstract/php-io-extension").to_s

class Php84ZtsGlfw < PhpIoExtension
  desc "1:1 PHP bindings of GLFW 3.4 for staged windows: monitors and video modes, windows, hints, attributes and callbacks, events, contexts, Vulkan surfaces and native handles, for PHP 8.4, thread safe (ZTS)"
  homepage "https://github.com/php-io-extensions/glfw"
  url "https://github.com/php-io-extensions/glfw/archive/a2f412ae240aeb19dae746602af96a0680d615ee.tar.gz"
  version "0.12.0"
  sha256 "1ce654442e33aae8d98da6bb54cb31fb7c14d1859023d873fedf712569c4ced9"
  license "MIT"

  bottle do
    root_url "https://github.com/php-io-extensions/homebrew-tap/releases/download/glfw-0.12.0"
    sha256 cellar: :any, arm64_tahoe:   "2fb933a770f4c6251a788250a2f98729383ba26c545453765fcee9f2227d9472"
    sha256 cellar: :any, arm64_sequoia: "83acd708f55b7ee0bad625903314fa27c8819b81be864037fc096180179072c9"
  end

  php_extension "glfw", series: "8.4", php: "shivammathur/php/php@8.4-zts", zts: true,
                priority: 30, configure: ["--enable-glfw"], requires: []

  depends_on "glfw"
end
