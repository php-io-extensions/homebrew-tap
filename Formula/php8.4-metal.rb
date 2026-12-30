# typed: false
# frozen_string_literal: true

# Written by extensions/formula.rb from php-io-extensions/metal. Not edited by hand.
# The tap's copy, beside this file. Homebrew also loads the copy of this file kept with the installed
# formula, which has none beside it: that one takes the published tap's.
abstract = File.expand_path("../Abstract/php-io-extension.rb", __dir__)
require File.exist?(abstract) ? abstract : Tap.fetch("php-io-extensions/tap").path.join("Abstract/php-io-extension").to_s

class Php84Metal < PhpIoExtension
  desc "1:1 PHP bindings of Metal and CAMetalLayer, as classes named after their native counterparts, for PHP 8.4"
  homepage "https://github.com/php-io-extensions/metal"
  url "https://github.com/php-io-extensions/metal/archive/8e4f376ef4a3953a38781abc428aa4874cdccec8.tar.gz"
  version "0.12.3"
  sha256 "fb3db9f3824a2222393d8c4375cc9e94081f86254ad90bbf9512a8935c64ca39"
  license "MIT"

  bottle do
    root_url "https://github.com/php-io-extensions/homebrew-tap/releases/download/metal-0.12.3"
    sha256 cellar: :any_skip_relocation, arm64_golden_gate: "c22911e331265fa361e736ed7183832adc872219f85aada3fc980a138eaedc03"
    sha256 cellar: :any_skip_relocation, arm64_tahoe:       "08eb58b992c420a58985c8cef84e2acb7671a3ba86830a3ede5f68b89b374358"
    sha256 cellar: :any_skip_relocation, arm64_sequoia:     "fbc651cacd5f2fd61e06d653eb6ee726c53ff0ef5854bfeb29ef3152a3974b81"
  end

  php_extension "metal", series: "8.4", php: "php@8.4", zts: false,
                priority: 30, configure: ["--enable-metal"], requires: []
end
