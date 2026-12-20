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
  url "https://github.com/php-io-extensions/appkit/archive/58f75e4ffd4df071d7b0bac0651f51ec877c239e.tar.gz"
  version "0.12.1"
  sha256 "8f1943a0ad1b8ff23154743030ca0aa79183375e70de4dd8f1252718d6842a4e"
  license "MIT"

  bottle do
    root_url "https://github.com/php-io-extensions/homebrew-tap/releases/download/appkit-0.12.1"
    sha256 cellar: :any_skip_relocation, arm64_tahoe:   "c5fcef55328fb8609585790d8e61f76a710402c9fa092b7b4f74529660a5b602"
    sha256 cellar: :any_skip_relocation, arm64_sequoia: "371bff2038df1d418a2b49ad5fe91a952704ffcf6a072dca8281a666275ec149"
  end

  php_extension "appkit", series: "8.4", php: "shivammathur/php/php@8.4-zts", zts: true,
                priority: 30, configure: ["--enable-appkit"], requires: []
end
