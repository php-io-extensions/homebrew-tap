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
  url "https://github.com/php-io-extensions/appkit/archive/ea5e3b7f37816c1aabd2dfe172d24a3efdf39ebc.tar.gz"
  version "0.12.2"
  sha256 "dc50139dc092924178b56bf9c178ad1d50eefc86864cc5213de2a857805052a8"
  license "MIT"

  bottle do
    root_url "https://github.com/php-io-extensions/homebrew-tap/releases/download/appkit-0.12.2"
    sha256 cellar: :any_skip_relocation, arm64_golden_gate: "c7185feb78b95cefd85bb9e3c2344dbbb4fef0a1a878b462d6aeb272a9fff6d1"
    sha256 cellar: :any_skip_relocation, arm64_tahoe:       "8fffaaed2b20e3ebf7ca3bf540ec808156bebb15dcf332595b4ecb832d3779c7"
    sha256 cellar: :any_skip_relocation, arm64_sequoia:     "0216dd25da716985097c212576c17f304b43f369730a6aa8a89e4c497fbd9f64"
  end

  php_extension "appkit", series: "8.4", php: "php@8.4", zts: false,
                priority: 30, configure: ["--enable-appkit"], requires: []
end
