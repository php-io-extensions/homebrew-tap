# typed: false
# frozen_string_literal: true

# Written by extensions/formula.rb from php-io-extensions/kqueue. Not edited by hand.
# Homebrew also loads the copy of this file kept with the installed formula, so the path starts at the tap
require Tap.fetch("php-io-extensions/tap").path.join("Abstract/php-io-extension").to_s

class Php84ZtsKqueue < PhpIoExtension
  desc "1:1 PHP bindings of kqueue(2): kqueue(), kevent(), kevent64(), EV_SET(), EV_SET64(), for PHP 8.4, thread safe (ZTS)"
  homepage "https://github.com/php-io-extensions/kqueue"
  url "https://github.com/php-io-extensions/kqueue/archive/f759452968de56b2a7eec5ed7043a9c57388d086.tar.gz"
  version "0.12.0"
  sha256 "0a798b2c616cb171827883a0307f8b2eeb7d94ddb76f635a9ed4d8328e64c0fd"
  license "MIT"

  bottle do
    root_url "https://github.com/php-io-extensions/homebrew-tap/releases/download/kqueue-0.12.0"
    sha256 cellar: :any_skip_relocation, arm64_tahoe:   "e26195c633507c477c6a10d7c421cb634abaea5ae8c66d8e782b19ad15c8a5d9"
    sha256 cellar: :any_skip_relocation, arm64_sequoia: "2fdf9060668d0cc1076c2ded1aee9060fb57762ba10aa3332df0b690519354ca"
  end

  php_extension "kqueue", series: "8.4", php: "shivammathur/php/php@8.4-zts", zts: true,
                priority: 30, configure: ["--enable-kqueue"], requires: []
end
