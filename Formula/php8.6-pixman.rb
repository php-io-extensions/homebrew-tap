# typed: false
# frozen_string_literal: true

# Written by extensions/formula.rb from php-io-extensions/pixman. Not edited by hand.
# The tap's copy, beside this file. Homebrew also loads the copy of this file kept with the installed
# formula, which has none beside it: that one takes the published tap's.
abstract = File.expand_path("../Abstract/php-io-extension.rb", __dir__)
require File.exist?(abstract) ? abstract : Tap.fetch("php-io-extensions/tap").path.join("Abstract/php-io-extension").to_s

class Php86Pixman < PhpIoExtension
  desc "1:1 PHP bindings of the system's pixman (0.42.2 or newer), the pixel-manipulation library under cairo and the X server, for PHP 8.6"
  homepage "https://github.com/php-io-extensions/pixman"
  url "https://github.com/php-io-extensions/pixman/archive/6a0083ddc8d0525791f5ae6e17bb0d5566aed6b2.tar.gz"
  version "0.12.0"
  sha256 "3b39af68925141e9863bd72eaebb2dbffe5112d2a6ef6ee09f27f103135938f2"
  license "MIT"

  bottle do
    root_url "https://github.com/php-io-extensions/homebrew-tap/releases/download/pixman-0.12.0"
    sha256 cellar: :any, arm64_tahoe:   "08ac3537c330c5f1a87b0a426f738be2759c767646a86409fab9f70ec26e2514"
    sha256 cellar: :any, arm64_sequoia: "0405e19543fc57fa20e21e21d02609e661e16220229edea6e06c26b33b4c2b34"
  end

  php_extension "pixman", series: "8.6", php: "php", zts: false,
                priority: 30, configure: ["--enable-pixman"], requires: []

  depends_on "pixman"
end
