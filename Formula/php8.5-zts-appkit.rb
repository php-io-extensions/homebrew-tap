# typed: false
# frozen_string_literal: true

# Written by extensions/formula.rb from php-io-extensions/appkit. Not edited by hand.
# The tap's copy, beside this file. Homebrew also loads the copy of this file kept with the installed
# formula, which has none beside it: that one takes the published tap's.
abstract = File.expand_path("../Abstract/php-io-extension.rb", __dir__)
require File.exist?(abstract) ? abstract : Tap.fetch("php-io-extensions/tap").path.join("Abstract/php-io-extension").to_s

class Php85ZtsAppkit < PhpIoExtension
  desc "1:1 PHP bindings of AppKit and the CoreFoundation run loop it runs on, as classes named after their native counterparts, for PHP 8.5, thread safe (ZTS)"
  homepage "https://github.com/php-io-extensions/appkit"
  url "https://github.com/php-io-extensions/appkit/archive/89481a10b21e6e3f714883b95f57c594dc5d073f.tar.gz"
  version "0.12.3"
  sha256 "c882790cfa4f5ff166211aa1139ba340fdff5a9e94cbebf271bc1e66ac0cb2ce"
  license "MIT"

  bottle do
    root_url "https://github.com/php-io-extensions/homebrew-tap/releases/download/appkit-0.12.3"
    sha256 cellar: :any_skip_relocation, arm64_golden_gate: "4d5717ad674c562a4a28746491dad4771c23289de99f0a0170fc162b6e55700a"
    sha256 cellar: :any_skip_relocation, arm64_tahoe:       "154f4d6f6a1a799629461895397eef74bca2a991ea87f6feb5bdf0d764c2a159"
    sha256 cellar: :any_skip_relocation, arm64_sequoia:     "cb760051058c0401e01124421011d2cb4b73332de97cc52487f96e65b90d4596"
  end

  php_extension "appkit", series: "8.5", php: "shivammathur/php/php@8.5-zts", zts: true,
                priority: 30, configure: ["--enable-appkit"], requires: []
end
