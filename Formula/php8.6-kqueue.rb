# typed: false
# frozen_string_literal: true

# Written by extensions/formula.rb from php-io-extensions/kqueue. Not edited by hand.
# Homebrew also loads the copy of this file kept with the installed formula, so the path starts at the tap
require Tap.fetch("php-io-extensions/tap").path.join("Abstract/php-io-extension").to_s

class Php86Kqueue < PhpIoExtension
  desc "1:1 PHP bindings of kqueue(2): kqueue(), kevent(), kevent64(), EV_SET(), EV_SET64(), for PHP 8.6"
  homepage "https://github.com/php-io-extensions/kqueue"
  url "https://github.com/php-io-extensions/kqueue/archive/f759452968de56b2a7eec5ed7043a9c57388d086.tar.gz"
  version "0.12.0"
  sha256 "0a798b2c616cb171827883a0307f8b2eeb7d94ddb76f635a9ed4d8328e64c0fd"
  license "MIT"

  bottle do
    root_url "https://github.com/php-io-extensions/homebrew-tap/releases/download/kqueue-0.12.0"
    sha256 cellar: :any_skip_relocation, arm64_tahoe:   "b4333f7ed0b4784e9dc77e54da97eade7e86148a9f72fa8e945f5322b1c746fd"
    sha256 cellar: :any_skip_relocation, arm64_sequoia: "ec458aab470bdbc60704e380f03d8c04e9b8e5155236319c9b4b5b3ecf8826e9"
  end

  php_extension "kqueue", series: "8.6", php: "php", zts: false,
                priority: 30, configure: ["--enable-kqueue"], requires: []
end
