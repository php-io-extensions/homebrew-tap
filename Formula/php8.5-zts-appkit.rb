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
  url "https://github.com/php-io-extensions/appkit/archive/ea5e3b7f37816c1aabd2dfe172d24a3efdf39ebc.tar.gz"
  version "0.12.2"
  sha256 "dc50139dc092924178b56bf9c178ad1d50eefc86864cc5213de2a857805052a8"
  license "MIT"

  bottle do
    root_url "https://github.com/php-io-extensions/homebrew-tap/releases/download/appkit-0.12.2"
    sha256 cellar: :any_skip_relocation, arm64_golden_gate: "22030ffb9e9f86385dfb455959e39f162272ebc49f5f2d2b2e2f82f4b14e2aed"
    sha256 cellar: :any_skip_relocation, arm64_tahoe:       "dbc983737f9c4cfe4f6fb03b2eb5374abc7938dd1117a3bc5ab5e8fe1eca79c3"
    sha256 cellar: :any_skip_relocation, arm64_sequoia:     "fe540e4376327bd6eb397bfdac0fd82d2eb4aee372e2f771cd75323b4b738585"
  end

  php_extension "appkit", series: "8.5", php: "shivammathur/php/php@8.5-zts", zts: true,
                priority: 30, configure: ["--enable-appkit"], requires: []
end
