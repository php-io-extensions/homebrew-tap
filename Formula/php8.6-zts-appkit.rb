# typed: false
# frozen_string_literal: true

# Written by extensions/formula.rb from php-io-extensions/appkit. Not edited by hand.
# The tap's copy, beside this file. Homebrew also loads the copy of this file kept with the installed
# formula, which has none beside it: that one takes the published tap's.
abstract = File.expand_path("../Abstract/php-io-extension.rb", __dir__)
require File.exist?(abstract) ? abstract : Tap.fetch("php-io-extensions/tap").path.join("Abstract/php-io-extension").to_s

class Php86ZtsAppkit < PhpIoExtension
  desc "1:1 PHP bindings of AppKit and the CoreFoundation run loop it runs on, as classes named after their native counterparts, for PHP 8.6, thread safe (ZTS)"
  homepage "https://github.com/php-io-extensions/appkit"
  url "https://github.com/php-io-extensions/appkit/archive/89481a10b21e6e3f714883b95f57c594dc5d073f.tar.gz"
  version "0.12.3"
  sha256 "c882790cfa4f5ff166211aa1139ba340fdff5a9e94cbebf271bc1e66ac0cb2ce"
  license "MIT"

  bottle do
    root_url "https://github.com/php-io-extensions/homebrew-tap/releases/download/appkit-0.12.3"
    sha256 cellar: :any_skip_relocation, arm64_golden_gate: "5180f997d6c590a007208ba35d2cbe3b0591d304635b2d06b408cb397bc2e361"
    sha256 cellar: :any_skip_relocation, arm64_tahoe:       "bcbe0f94d91c523b3ac1c98b12f856048f057650b7ecb7664dd0fe4204f861ac"
    sha256 cellar: :any_skip_relocation, arm64_sequoia:     "2276bbc849227485c5fdefb22c534a64dbe85cebfd2850cc9624c9a95861f995"
  end

  php_extension "appkit", series: "8.6", php: "shivammathur/php/php@8.6-zts", zts: true,
                priority: 30, configure: ["--enable-appkit"], requires: []
end
