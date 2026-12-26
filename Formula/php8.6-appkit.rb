# typed: false
# frozen_string_literal: true

# Written by extensions/formula.rb from php-io-extensions/appkit. Not edited by hand.
# The tap's copy, beside this file. Homebrew also loads the copy of this file kept with the installed
# formula, which has none beside it: that one takes the published tap's.
abstract = File.expand_path("../Abstract/php-io-extension.rb", __dir__)
require File.exist?(abstract) ? abstract : Tap.fetch("php-io-extensions/tap").path.join("Abstract/php-io-extension").to_s

class Php86Appkit < PhpIoExtension
  desc "1:1 PHP bindings of AppKit and the CoreFoundation run loop it runs on, as classes named after their native counterparts, for PHP 8.6"
  homepage "https://github.com/php-io-extensions/appkit"
  url "https://github.com/php-io-extensions/appkit/archive/ea5e3b7f37816c1aabd2dfe172d24a3efdf39ebc.tar.gz"
  version "0.12.2"
  sha256 "dc50139dc092924178b56bf9c178ad1d50eefc86864cc5213de2a857805052a8"
  license "MIT"

  bottle do
    root_url "https://github.com/php-io-extensions/homebrew-tap/releases/download/appkit-0.12.2"
    sha256 cellar: :any_skip_relocation, arm64_golden_gate: "6b492f5eec9b107c9d8803d90c41206f6baa855566b15c794da97f3e98077fd5"
    sha256 cellar: :any_skip_relocation, arm64_tahoe:       "3fabfed57a1c3a3b1a02fa1bac064796868848289f332298a5cfd7200b9bba6f"
    sha256 cellar: :any_skip_relocation, arm64_sequoia:     "071270b880845c8025cf49a4d988f911fbeb066ea766615bdf78624d1b7df796"
  end

  php_extension "appkit", series: "8.6", php: "php", zts: false,
                priority: 30, configure: ["--enable-appkit"], requires: []
end
