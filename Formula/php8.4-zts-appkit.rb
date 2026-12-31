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
  url "https://github.com/php-io-extensions/appkit/archive/4987b6370f0bdf5a3dccfa488eacff1509e4e64c.tar.gz"
  version "0.12.6"
  sha256 "dee9f4c90257316038ac79c86c328c6c26a7ec7c1a512089554afe15d2815d5e"
  license "MIT"

  bottle do
    root_url "https://github.com/php-io-extensions/homebrew-tap/releases/download/appkit-0.12.6"
    sha256 cellar: :any_skip_relocation, arm64_golden_gate: "ac4c4da723219764c1e29137b25be535b7f4a103ef94b8de94bed8e5c9102ca3"
    sha256 cellar: :any_skip_relocation, arm64_tahoe:       "fbe3856a0dcab1ea8bab79456bd0b9759875fdb7c4863760a309f88dc7c62d21"
    sha256 cellar: :any_skip_relocation, arm64_sequoia:     "4765acbca128797e62db80605263741fad1bc9a1db9eee59788ba49cd2f86daf"
  end

  php_extension "appkit", series: "8.4", php: "shivammathur/php/php@8.4-zts", zts: true,
                priority: 30, configure: ["--enable-appkit"], requires: []
end
