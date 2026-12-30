# typed: false
# frozen_string_literal: true

# Written by extensions/formula.rb from php-io-extensions/metal. Not edited by hand.
# The tap's copy, beside this file. Homebrew also loads the copy of this file kept with the installed
# formula, which has none beside it: that one takes the published tap's.
abstract = File.expand_path("../Abstract/php-io-extension.rb", __dir__)
require File.exist?(abstract) ? abstract : Tap.fetch("php-io-extensions/tap").path.join("Abstract/php-io-extension").to_s

class Php86ZtsMetal < PhpIoExtension
  desc "1:1 PHP bindings of Metal and CAMetalLayer, as classes named after their native counterparts, for PHP 8.6, thread safe (ZTS)"
  homepage "https://github.com/php-io-extensions/metal"
  url "https://github.com/php-io-extensions/metal/archive/8e4f376ef4a3953a38781abc428aa4874cdccec8.tar.gz"
  version "0.12.3"
  sha256 "fb3db9f3824a2222393d8c4375cc9e94081f86254ad90bbf9512a8935c64ca39"
  license "MIT"

  bottle do
    root_url "https://github.com/php-io-extensions/homebrew-tap/releases/download/metal-0.12.3"
    sha256 cellar: :any_skip_relocation, arm64_golden_gate: "9bece080bf5bbb58bf01738803e20ae1e1cbbdaf74967f40048edcdc01acb9d4"
    sha256 cellar: :any_skip_relocation, arm64_tahoe:       "6e5856dcc3d43c994daef728d54b06c17ca212b4cf0a189bb5965c305b061f1d"
    sha256 cellar: :any_skip_relocation, arm64_sequoia:     "ed2d8f9912390fca64b02024457cc8267a66a815a22942fe97139ca1277e922e"
  end

  php_extension "metal", series: "8.6", php: "shivammathur/php/php@8.6-zts", zts: true,
                priority: 30, configure: ["--enable-metal"], requires: []
end
