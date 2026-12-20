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
  url "https://github.com/php-io-extensions/appkit/archive/58f75e4ffd4df071d7b0bac0651f51ec877c239e.tar.gz"
  version "0.12.1"
  sha256 "8f1943a0ad1b8ff23154743030ca0aa79183375e70de4dd8f1252718d6842a4e"
  license "MIT"

  bottle do
    root_url "https://github.com/php-io-extensions/homebrew-tap/releases/download/appkit-0.12.1"
    sha256 cellar: :any_skip_relocation, arm64_tahoe:   "374de0f5d7fdfee4181fc1cfb1f64dc69717ba97357d62fc768618f02a5455e0"
    sha256 cellar: :any_skip_relocation, arm64_sequoia: "1e47a7acb0f823726e6c979c65dc9b5055160a4a8a70a5e6da256bceda1c5518"
  end

  php_extension "appkit", series: "8.5", php: "shivammathur/php/php@8.5-zts", zts: true,
                priority: 30, configure: ["--enable-appkit"], requires: []
end
