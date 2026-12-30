# typed: false
# frozen_string_literal: true

# Written by extensions/formula.rb from php-io-extensions/metal. Not edited by hand.
# The tap's copy, beside this file. Homebrew also loads the copy of this file kept with the installed
# formula, which has none beside it: that one takes the published tap's.
abstract = File.expand_path("../Abstract/php-io-extension.rb", __dir__)
require File.exist?(abstract) ? abstract : Tap.fetch("php-io-extensions/tap").path.join("Abstract/php-io-extension").to_s

class Php85Metal < PhpIoExtension
  desc "1:1 PHP bindings of Metal and CAMetalLayer, as classes named after their native counterparts, for PHP 8.5"
  homepage "https://github.com/php-io-extensions/metal"
  url "https://github.com/php-io-extensions/metal/archive/8e4f376ef4a3953a38781abc428aa4874cdccec8.tar.gz"
  version "0.12.3"
  sha256 "fb3db9f3824a2222393d8c4375cc9e94081f86254ad90bbf9512a8935c64ca39"
  license "MIT"

  bottle do
    root_url "https://github.com/php-io-extensions/homebrew-tap/releases/download/metal-0.12.3"
    sha256 cellar: :any_skip_relocation, arm64_golden_gate: "09d72076b07a4eafda6f5b567254d91fa539e9acde56f43eb54b12a9d674e64e"
    sha256 cellar: :any_skip_relocation, arm64_tahoe:       "506b603a2a15b4a20cecb79b0fe1a0a3d6a82614e236706b510e4c66ca3a7aef"
    sha256 cellar: :any_skip_relocation, arm64_sequoia:     "b3f3c9ef2987f1a7e5c5a88211c6289c058eb283ae042ec83b7259b2d29966f6"
  end

  php_extension "metal", series: "8.5", php: "php@8.5", zts: false,
                priority: 30, configure: ["--enable-metal"], requires: []
end
