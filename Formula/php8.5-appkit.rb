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
  url "https://github.com/php-io-extensions/appkit/archive/ea5e3b7f37816c1aabd2dfe172d24a3efdf39ebc.tar.gz"
  version "0.12.2"
  sha256 "dc50139dc092924178b56bf9c178ad1d50eefc86864cc5213de2a857805052a8"
  license "MIT"

  bottle do
    root_url "https://github.com/php-io-extensions/homebrew-tap/releases/download/appkit-0.12.2"
    sha256 cellar: :any_skip_relocation, arm64_golden_gate: "4bc9554071ef72c669b8aa63f9ecc1f6d6fa9c3043475c5402259d101cade7e2"
    sha256 cellar: :any_skip_relocation, arm64_tahoe:       "298c979b3c561c2e7f9f6dd274ea059f5bd034d3ed6fbae150f2238788cc53c9"
    sha256 cellar: :any_skip_relocation, arm64_sequoia:     "84da62cf10040fa21e5c4eb47ea94e6be02cf70ee1c4e5f409c07a9d3851c3da"
  end

  php_extension "appkit", series: "8.5", php: "php@8.5", zts: false,
                priority: 30, configure: ["--enable-appkit"], requires: []
end
