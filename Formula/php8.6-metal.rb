# typed: false
# frozen_string_literal: true

# Written by extensions/formula.rb from php-io-extensions/metal. Not edited by hand.
# The tap's copy, beside this file. Homebrew also loads the copy of this file kept with the installed
# formula, which has none beside it: that one takes the published tap's.
abstract = File.expand_path("../Abstract/php-io-extension.rb", __dir__)
require File.exist?(abstract) ? abstract : Tap.fetch("php-io-extensions/tap").path.join("Abstract/php-io-extension").to_s

class Php86Metal < PhpIoExtension
  desc "1:1 PHP bindings of Metal and CAMetalLayer, as classes named after their native counterparts, for PHP 8.6"
  homepage "https://github.com/php-io-extensions/metal"
  url "https://github.com/php-io-extensions/metal/archive/8e4f376ef4a3953a38781abc428aa4874cdccec8.tar.gz"
  version "0.12.3"
  sha256 "fb3db9f3824a2222393d8c4375cc9e94081f86254ad90bbf9512a8935c64ca39"
  license "MIT"

  bottle do
    root_url "https://github.com/php-io-extensions/homebrew-tap/releases/download/metal-0.12.3"
    sha256 cellar: :any_skip_relocation, arm64_golden_gate: "349b547fce5bc599085cea0e699f875707627b8d9efa908c9ad1998e4e7646f4"
    sha256 cellar: :any_skip_relocation, arm64_tahoe:       "c05e7aa5f1de419b64b00578229f4e558b9a7a5f354caaee59b6bc8342405948"
    sha256 cellar: :any_skip_relocation, arm64_sequoia:     "01aaf86c7903d12adf843f69f73f6412a7547df2c2d9250ab2915471b102db9e"
  end

  php_extension "metal", series: "8.6", php: "php", zts: false,
                priority: 30, configure: ["--enable-metal"], requires: []
end
