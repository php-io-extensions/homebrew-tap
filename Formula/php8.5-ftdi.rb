# typed: false
# frozen_string_literal: true

# Written by extensions/formula.rb from php-io-extensions/ftdi. Not edited by hand.
# The tap's copy, beside this file. Homebrew also loads the copy of this file kept with the installed
# formula, which has none beside it: that one takes the published tap's.
abstract = File.expand_path("../Abstract/php-io-extension.rb", __dir__)
require File.exist?(abstract) ? abstract : Tap.fetch("php-io-extensions/tap").path.join("Abstract/php-io-extension").to_s

class Php85Ftdi < PhpIoExtension
  desc "PHP bindings of libftdi1: FTDI USB devices, MPSSE, async transfers and EEPROM, for PHP 8.5"
  homepage "https://github.com/php-io-extensions/ftdi"
  url "https://github.com/php-io-extensions/ftdi/archive/2a83296ca5a212f8030c8a90b6ab9b70d418cb76.tar.gz"
  version "0.12.0"
  sha256 "81ad7899f484a120805bf88d9a90ee6e82236a5b036606bd1e1d8ee5d7eb2796"
  license "MIT"

  bottle do
    root_url "https://github.com/php-io-extensions/homebrew-tap/releases/download/ftdi-0.12.0"
    sha256 cellar: :any, arm64_tahoe:   "b25fbe5020e5563a202b5824c003e3cf7bbae8e01b9a868502597a83a458e9de"
    sha256 cellar: :any, arm64_sequoia: "71a3c4d90a08cefadc21bde5ce8fc1bddf2945e436d5c4b8c5010e0822d6b190"
  end

  php_extension "ftdi", series: "8.5", php: "php@8.5", zts: false,
                priority: 30, configure: ["--enable-ftdi"], requires: []

  depends_on "libftdi"
  depends_on "libusb"
end
