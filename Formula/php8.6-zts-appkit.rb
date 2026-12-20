# typed: false
# frozen_string_literal: true

# Written by extensions/formula.rb from php-io-extensions/appkit. Not edited by hand.
# The tap's copy, beside this file. Homebrew also loads the copy of this file kept with the installed
# formula, which has none beside it: that one takes the published tap's.
abstract = File.expand_path("../Abstract/php-io-extension.rb", __dir__)
require File.exist?(abstract) ? abstract : Tap.fetch("php-io-extensions/tap").path.join("Abstract/php-io-extension").to_s

class Php86ZtsAppkit < PhpIoExtension
  desc "1:1 PHP bindings of AppKit and the CoreFoundation run loop it runs on, as classes named after their native counterparts, for PHP 8.6, thread safe (ZTS)"
  homepage "https://github.com/php-io-extensions/appkit"
  url "https://github.com/php-io-extensions/appkit/archive/58f75e4ffd4df071d7b0bac0651f51ec877c239e.tar.gz"
  version "0.12.1"
  sha256 "8f1943a0ad1b8ff23154743030ca0aa79183375e70de4dd8f1252718d6842a4e"
  license "MIT"

  bottle do
    root_url "https://github.com/php-io-extensions/homebrew-tap/releases/download/appkit-0.12.1"
    sha256 cellar: :any_skip_relocation, arm64_tahoe:   "90cf34f6cb3ce4754cf3911d4b3eb3752d227d014bb1695752f4409e8394d8de"
    sha256 cellar: :any_skip_relocation, arm64_sequoia: "76f3f1487a70b73af640bc399822d9a5047d150a32038aec04c9e2ce4d8b0281"
  end

  php_extension "appkit", series: "8.6", php: "shivammathur/php/php@8.6-zts", zts: true,
                priority: 30, configure: ["--enable-appkit"], requires: []
end
