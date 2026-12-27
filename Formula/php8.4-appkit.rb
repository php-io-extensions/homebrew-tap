# typed: false
# frozen_string_literal: true

# Written by extensions/formula.rb from php-io-extensions/appkit. Not edited by hand.
# The tap's copy, beside this file. Homebrew also loads the copy of this file kept with the installed
# formula, which has none beside it: that one takes the published tap's.
abstract = File.expand_path("../Abstract/php-io-extension.rb", __dir__)
require File.exist?(abstract) ? abstract : Tap.fetch("php-io-extensions/tap").path.join("Abstract/php-io-extension").to_s

class Php84Appkit < PhpIoExtension
  desc "1:1 PHP bindings of AppKit and the CoreFoundation run loop it runs on, as classes named after their native counterparts, for PHP 8.4"
  homepage "https://github.com/php-io-extensions/appkit"
  url "https://github.com/php-io-extensions/appkit/archive/89481a10b21e6e3f714883b95f57c594dc5d073f.tar.gz"
  version "0.12.3"
  sha256 "c882790cfa4f5ff166211aa1139ba340fdff5a9e94cbebf271bc1e66ac0cb2ce"
  license "MIT"

  bottle do
    root_url "https://github.com/php-io-extensions/homebrew-tap/releases/download/appkit-0.12.3"
    sha256 cellar: :any_skip_relocation, arm64_golden_gate: "ca6cf30abf99527cda546e9fa65ecaf4f59813a750d0d2b17155836629cb6850"
    sha256 cellar: :any_skip_relocation, arm64_tahoe:       "87e6a9e3474ebfe760de6bdc7f8b8564bc3bd2b5968f75db33afae4eeef0ecf0"
    sha256 cellar: :any_skip_relocation, arm64_sequoia:     "888ad4d9cc8ed21bdacd3698bc9e94ae322939f0ba2520d6a0ff7c3badd01c99"
  end

  php_extension "appkit", series: "8.4", php: "php@8.4", zts: false,
                priority: 30, configure: ["--enable-appkit"], requires: []
end
