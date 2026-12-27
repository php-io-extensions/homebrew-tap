# typed: false
# frozen_string_literal: true

# Written by extensions/formula.rb from php-io-extensions/appkit. Not edited by hand.
# The tap's copy, beside this file. Homebrew also loads the copy of this file kept with the installed
# formula, which has none beside it: that one takes the published tap's.
abstract = File.expand_path("../Abstract/php-io-extension.rb", __dir__)
require File.exist?(abstract) ? abstract : Tap.fetch("php-io-extensions/tap").path.join("Abstract/php-io-extension").to_s

class Php84ZtsAppkit < PhpIoExtension
  desc "1:1 PHP bindings of AppKit and the CoreFoundation run loop it runs on, as classes named after their native counterparts, for PHP 8.4, thread safe (ZTS)"
  homepage "https://github.com/php-io-extensions/appkit"
  url "https://github.com/php-io-extensions/appkit/archive/89481a10b21e6e3f714883b95f57c594dc5d073f.tar.gz"
  version "0.12.3"
  sha256 "c882790cfa4f5ff166211aa1139ba340fdff5a9e94cbebf271bc1e66ac0cb2ce"
  license "MIT"

  bottle do
    root_url "https://github.com/php-io-extensions/homebrew-tap/releases/download/appkit-0.12.3"
    sha256 cellar: :any_skip_relocation, arm64_golden_gate: "497e32e8752e320505b94aca42b81a11404630c3264736553a3ffa5fe62131e2"
    sha256 cellar: :any_skip_relocation, arm64_tahoe:       "9bb3dcbd1815038ddc062443dbae363355168d7d50b06bcf310868d4419133fa"
    sha256 cellar: :any_skip_relocation, arm64_sequoia:     "60ce14120f5d07bcbb0f06bc231381a1493a1f214decbd7bb759e0a6afa4fa3a"
  end

  php_extension "appkit", series: "8.4", php: "shivammathur/php/php@8.4-zts", zts: true,
                priority: 30, configure: ["--enable-appkit"], requires: []
end
