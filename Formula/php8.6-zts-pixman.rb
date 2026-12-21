# typed: false
# frozen_string_literal: true

# Written by extensions/formula.rb from php-io-extensions/pixman. Not edited by hand.
# The tap's copy, beside this file. Homebrew also loads the copy of this file kept with the installed
# formula, which has none beside it: that one takes the published tap's.
abstract = File.expand_path("../Abstract/php-io-extension.rb", __dir__)
require File.exist?(abstract) ? abstract : Tap.fetch("php-io-extensions/tap").path.join("Abstract/php-io-extension").to_s

class Php86ZtsPixman < PhpIoExtension
  desc "1:1 PHP bindings of the system's pixman (0.42.2 or newer), the pixel-manipulation library under cairo and the X server, for PHP 8.6, thread safe (ZTS)"
  homepage "https://github.com/php-io-extensions/pixman"
  url "https://github.com/php-io-extensions/pixman/archive/6a0083ddc8d0525791f5ae6e17bb0d5566aed6b2.tar.gz"
  version "0.12.0"
  sha256 "3b39af68925141e9863bd72eaebb2dbffe5112d2a6ef6ee09f27f103135938f2"
  license "MIT"

  bottle do
    root_url "https://github.com/php-io-extensions/homebrew-tap/releases/download/pixman-0.12.0"
    sha256 cellar: :any, arm64_tahoe:   "f6a660ccd2f00de2434c1170b3461766f322813c7f13b6a8a0f610872c2645d9"
    sha256 cellar: :any, arm64_sequoia: "e217870d7d75b31cecb2a8d54fcc65c3fe68e22aa4de2452f94f48510a26f154"
  end

  php_extension "pixman", series: "8.6", php: "shivammathur/php/php@8.6-zts", zts: true,
                priority: 30, configure: ["--enable-pixman"], requires: []

  depends_on "pixman"
end
