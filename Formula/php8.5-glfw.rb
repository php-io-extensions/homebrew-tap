# typed: false
# frozen_string_literal: true

# Written by extensions/formula.rb from php-io-extensions/glfw. Not edited by hand.
# The tap's copy, beside this file. Homebrew also loads the copy of this file kept with the installed
# formula, which has none beside it: that one takes the published tap's.
abstract = File.expand_path("../Abstract/php-io-extension.rb", __dir__)
require File.exist?(abstract) ? abstract : Tap.fetch("php-io-extensions/tap").path.join("Abstract/php-io-extension").to_s

class Php85Glfw < PhpIoExtension
  desc "1:1 PHP bindings of GLFW 3.4 for staged windows: monitors and video modes, windows, hints, attributes and callbacks, events, contexts, Vulkan surfaces and native handles, for PHP 8.5"
  homepage "https://github.com/php-io-extensions/glfw"
  url "https://github.com/php-io-extensions/glfw/archive/a2f412ae240aeb19dae746602af96a0680d615ee.tar.gz"
  version "0.12.0"
  sha256 "1ce654442e33aae8d98da6bb54cb31fb7c14d1859023d873fedf712569c4ced9"
  license "MIT"

  bottle do
    root_url "https://github.com/php-io-extensions/homebrew-tap/releases/download/glfw-0.12.0"
    sha256 cellar: :any, arm64_tahoe:   "c2329dd2f0cba1fd6e803957845d8abcf24dc16f872cd207a243c2e81aaa1e57"
    sha256 cellar: :any, arm64_sequoia: "0bae0e2ec2a7d15acb4fdef828af4f0e3c41cc40f1363b0b63495ce2ae3225e7"
  end

  php_extension "glfw", series: "8.5", php: "php@8.5", zts: false,
                priority: 30, configure: ["--enable-glfw"], requires: []

  depends_on "glfw"
end
