# typed: false
# frozen_string_literal: true

# Written by extensions/formula.rb from php-io-extensions/appkit. Not edited by hand.
# The tap's copy, beside this file. Homebrew also loads the copy of this file kept with the installed
# formula, which has none beside it: that one takes the published tap's.
abstract = File.expand_path("../Abstract/php-io-extension.rb", __dir__)
require File.exist?(abstract) ? abstract : Tap.fetch("php-io-extensions/tap").path.join("Abstract/php-io-extension").to_s

class Php85Appkit < PhpIoExtension
  desc "1:1 PHP bindings of AppKit and the CoreFoundation run loop it runs on, as classes named after their native counterparts, for PHP 8.5"
  homepage "https://github.com/php-io-extensions/appkit"
  url "https://github.com/php-io-extensions/appkit/archive/89481a10b21e6e3f714883b95f57c594dc5d073f.tar.gz"
  version "0.12.3"
  sha256 "c882790cfa4f5ff166211aa1139ba340fdff5a9e94cbebf271bc1e66ac0cb2ce"
  license "MIT"

  bottle do
    root_url "https://github.com/php-io-extensions/homebrew-tap/releases/download/appkit-0.12.3"
    sha256 cellar: :any_skip_relocation, arm64_golden_gate: "f922c8c0ef650e19d9cabc17da4fe9c7da15a961572be19efc393c7462618026"
    sha256 cellar: :any_skip_relocation, arm64_tahoe:       "dacfc595727968d446b470a2a7b5a8560dae949790fddf59f0838d97e2ee0ddf"
    sha256 cellar: :any_skip_relocation, arm64_sequoia:     "1653fc69f82596381596d1eb5a9898cf8ca1712bf11ab81debc662561c08af0c"
  end

  php_extension "appkit", series: "8.5", php: "php@8.5", zts: false,
                priority: 30, configure: ["--enable-appkit"], requires: []
end
