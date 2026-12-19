# typed: false
# frozen_string_literal: true

# Written by extensions/formula.rb from php-io-extensions/ftdi. Not edited by hand.
# The tap's copy, beside this file. Homebrew also loads the copy of this file kept with the installed
# formula, which has none beside it: that one takes the published tap's.
abstract = File.expand_path("../Abstract/php-io-extension.rb", __dir__)
require File.exist?(abstract) ? abstract : Tap.fetch("php-io-extensions/tap").path.join("Abstract/php-io-extension").to_s

class Php84ZtsFtdi < PhpIoExtension
  desc "PHP bindings of libftdi1: FTDI USB devices, MPSSE, async transfers and EEPROM, for PHP 8.4, thread safe (ZTS)"
  homepage "https://github.com/php-io-extensions/ftdi"
  url "https://github.com/php-io-extensions/ftdi/archive/2a83296ca5a212f8030c8a90b6ab9b70d418cb76.tar.gz"
  version "0.12.0"
  sha256 "81ad7899f484a120805bf88d9a90ee6e82236a5b036606bd1e1d8ee5d7eb2796"
  license "MIT"

  bottle do
    root_url "https://github.com/php-io-extensions/homebrew-tap/releases/download/ftdi-0.12.0"
    sha256 cellar: :any, arm64_tahoe:   "e134227bfbfbd9260daa44a723a2a69fa9ce623a1d28d206c0f5d1d0f2e725de"
    sha256 cellar: :any, arm64_sequoia: "4abc03f5ba16485a181429413473ab5b1daf2318bc4ae0007fc55e3ba73d164c"
  end

  php_extension "ftdi", series: "8.4", php: "shivammathur/php/php@8.4-zts", zts: true,
                priority: 30, configure: ["--enable-ftdi"], requires: []

  depends_on "libftdi"
  depends_on "libusb"
end
