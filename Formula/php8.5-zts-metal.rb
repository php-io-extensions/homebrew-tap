# typed: false
# frozen_string_literal: true

# Written by extensions/formula.rb from php-io-extensions/metal. Not edited by hand.
# The tap's copy, beside this file. Homebrew also loads the copy of this file kept with the installed
# formula, which has none beside it: that one takes the published tap's.
abstract = File.expand_path("../Abstract/php-io-extension.rb", __dir__)
require File.exist?(abstract) ? abstract : Tap.fetch("php-io-extensions/tap").path.join("Abstract/php-io-extension").to_s

class Php85ZtsMetal < PhpIoExtension
  desc "1:1 PHP bindings of Metal and CAMetalLayer, as classes named after their native counterparts, for PHP 8.5, thread safe (ZTS)"
  homepage "https://github.com/php-io-extensions/metal"
  url "https://github.com/php-io-extensions/metal/archive/8e4f376ef4a3953a38781abc428aa4874cdccec8.tar.gz"
  version "0.12.3"
  sha256 "fb3db9f3824a2222393d8c4375cc9e94081f86254ad90bbf9512a8935c64ca39"
  license "MIT"

  bottle do
    root_url "https://github.com/php-io-extensions/homebrew-tap/releases/download/metal-0.12.3"
    sha256 cellar: :any_skip_relocation, arm64_golden_gate: "2c23c5bc34707d0e4a1331646491f6ca8ceec39268f75b7687353924ff2a4b15"
    sha256 cellar: :any_skip_relocation, arm64_tahoe:       "f5e5a37b3e3f6a91a48566e8a32794acb9d7a998618b0f5ee7346ec5d5663d45"
    sha256 cellar: :any_skip_relocation, arm64_sequoia:     "cd6f3608a5db8f9538d5485f690a0c57cc838506b629dd7a464709f86cdcbe33"
  end

  php_extension "metal", series: "8.5", php: "shivammathur/php/php@8.5-zts", zts: true,
                priority: 30, configure: ["--enable-metal"], requires: []
end
