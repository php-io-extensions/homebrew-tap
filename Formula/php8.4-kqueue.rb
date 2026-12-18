# typed: false
# frozen_string_literal: true

# Written by extensions/formula.rb from php-io-extensions/kqueue. Not edited by hand.
# Homebrew also loads the copy of this file kept with the installed formula, so the path starts at the tap
require Tap.fetch("php-io-extensions/tap").path.join("Abstract/php-io-extension").to_s

class Php84Kqueue < PhpIoExtension
  desc "1:1 PHP bindings of kqueue(2): kqueue(), kevent(), kevent64(), EV_SET(), EV_SET64(), for PHP 8.4"
  homepage "https://github.com/php-io-extensions/kqueue"
  url "https://github.com/php-io-extensions/kqueue/archive/f759452968de56b2a7eec5ed7043a9c57388d086.tar.gz"
  version "0.12.0"
  sha256 "0a798b2c616cb171827883a0307f8b2eeb7d94ddb76f635a9ed4d8328e64c0fd"
  license "MIT"

  bottle do
    root_url "https://github.com/php-io-extensions/homebrew-tap/releases/download/kqueue-0.12.0"
    sha256 cellar: :any_skip_relocation, arm64_tahoe:   "f3e175c9dc53a601c7dd8a39a0268af14cf21fe4788490c8fbf0527bc8267307"
    sha256 cellar: :any_skip_relocation, arm64_sequoia: "7196ccb8c9782f12450c6c1bbfc3e68aba0774cf0e63c6b56a114bb61efc1acd"
  end

  php_extension "kqueue", series: "8.4", php: "php@8.4", zts: false,
                priority: 30, configure: ["--enable-kqueue"], requires: []
end
