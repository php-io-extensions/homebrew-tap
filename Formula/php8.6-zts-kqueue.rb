# typed: false
# frozen_string_literal: true

# Written by extensions/formula.rb from php-io-extensions/kqueue. Not edited by hand.
# Homebrew also loads the copy of this file kept with the installed formula, so the path starts at the tap
require Tap.fetch("php-io-extensions/tap").path.join("Abstract/php-io-extension").to_s

class Php86ZtsKqueue < PhpIoExtension
  desc "1:1 PHP bindings of kqueue(2): kqueue(), kevent(), kevent64(), EV_SET(), EV_SET64(), for PHP 8.6, thread safe (ZTS)"
  homepage "https://github.com/php-io-extensions/kqueue"
  url "https://github.com/php-io-extensions/kqueue/archive/f759452968de56b2a7eec5ed7043a9c57388d086.tar.gz"
  version "0.12.0"
  sha256 "0a798b2c616cb171827883a0307f8b2eeb7d94ddb76f635a9ed4d8328e64c0fd"
  license "MIT"

  bottle do
    root_url "https://github.com/php-io-extensions/homebrew-tap/releases/download/kqueue-0.12.0"
    sha256 cellar: :any_skip_relocation, arm64_tahoe:   "4c2fa0e83ee4bd44d0a7f3045526c8e25f0e6a243f61f4797e6c60d91ead4422"
    sha256 cellar: :any_skip_relocation, arm64_sequoia: "2dbe7da478ff662deac5d7dde00ef3f5034b98a4504866b97b74826c1bbdf6f5"
  end

  php_extension "kqueue", series: "8.6", php: "shivammathur/php/php@8.6-zts", zts: true,
                priority: 30, configure: ["--enable-kqueue"], requires: []
end
