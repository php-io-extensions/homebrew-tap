# typed: false
# frozen_string_literal: true

# Written by extensions/formula.rb from php-io-extensions/ftdi. Not edited by hand.
# The tap's copy, beside this file. Homebrew also loads the copy of this file kept with the installed
# formula, which has none beside it: that one takes the published tap's.
abstract = File.expand_path("../Abstract/php-io-extension.rb", __dir__)
require File.exist?(abstract) ? abstract : Tap.fetch("php-io-extensions/tap").path.join("Abstract/php-io-extension").to_s

class Php86Ftdi < PhpIoExtension
  desc "PHP bindings of libftdi1: FTDI USB devices, MPSSE, async transfers and EEPROM, for PHP 8.6"
  homepage "https://github.com/php-io-extensions/ftdi"
  url "https://github.com/php-io-extensions/ftdi/archive/2a83296ca5a212f8030c8a90b6ab9b70d418cb76.tar.gz"
  version "0.12.0"
  sha256 "81ad7899f484a120805bf88d9a90ee6e82236a5b036606bd1e1d8ee5d7eb2796"
  license "MIT"

  bottle do
    root_url "https://github.com/php-io-extensions/homebrew-tap/releases/download/ftdi-0.12.0"
    sha256 cellar: :any, arm64_tahoe:   "a21a33c8468572cb4427dc8b0b1d8e7dc351e09c28d96899dfdeff55ebb5c730"
    sha256 cellar: :any, arm64_sequoia: "f4b5afd74163b8db364854abcae8d8a5d6a1314f2cc3a7fdf4771f1e0e73f446"
  end

  php_extension "ftdi", series: "8.6", php: "php", zts: false,
                priority: 30, configure: ["--enable-ftdi"], requires: []

  depends_on "libftdi"
  depends_on "libusb"
end
