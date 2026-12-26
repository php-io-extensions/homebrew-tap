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
  url "https://github.com/php-io-extensions/appkit/archive/ea5e3b7f37816c1aabd2dfe172d24a3efdf39ebc.tar.gz"
  version "0.12.2"
  sha256 "dc50139dc092924178b56bf9c178ad1d50eefc86864cc5213de2a857805052a8"
  license "MIT"

  bottle do
    root_url "https://github.com/php-io-extensions/homebrew-tap/releases/download/appkit-0.12.2"
    sha256 cellar: :any_skip_relocation, arm64_golden_gate: "620d7c1149e59a6572237de5c15b9bf020afa0bba5f186feb09a271fcde5726e"
    sha256 cellar: :any_skip_relocation, arm64_tahoe:       "6e5a825130d655a1d52b062f57af4ac1e7ee7d51496095c0725179211b85cd32"
    sha256 cellar: :any_skip_relocation, arm64_sequoia:     "3228bbf99f9466896f7f2baf77b19eabbe3e87cc96369cd521d2e537e2e23bd6"
  end

  php_extension "appkit", series: "8.4", php: "shivammathur/php/php@8.4-zts", zts: true,
                priority: 30, configure: ["--enable-appkit"], requires: []
end
