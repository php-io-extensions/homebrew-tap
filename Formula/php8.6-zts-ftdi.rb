# typed: false
# frozen_string_literal: true

# Written by extensions/formula.rb from php-io-extensions/ftdi. Not edited by hand.
# The tap's copy, beside this file. Homebrew also loads the copy of this file kept with the installed
# formula, which has none beside it: that one takes the published tap's.
abstract = File.expand_path("../Abstract/php-io-extension.rb", __dir__)
require File.exist?(abstract) ? abstract : Tap.fetch("php-io-extensions/tap").path.join("Abstract/php-io-extension").to_s

class Php86ZtsFtdi < PhpIoExtension
  desc "PHP bindings of libftdi1: FTDI USB devices, MPSSE, async transfers and EEPROM, for PHP 8.6, thread safe (ZTS)"
  homepage "https://github.com/php-io-extensions/ftdi"
  url "https://github.com/php-io-extensions/ftdi/archive/2a83296ca5a212f8030c8a90b6ab9b70d418cb76.tar.gz"
  version "0.12.0"
  sha256 "81ad7899f484a120805bf88d9a90ee6e82236a5b036606bd1e1d8ee5d7eb2796"
  license "MIT"

  bottle do
    root_url "https://github.com/php-io-extensions/homebrew-tap/releases/download/ftdi-0.12.0"
    sha256 cellar: :any, arm64_tahoe:   "d9fb1da3231aa1a6daee6150c515ed03a96e615a20daa2809e8568a6312b6333"
    sha256 cellar: :any, arm64_sequoia: "322a2432b2cfa8bbcada9e888bbbc8636d080f594c9d7ef36f7c05bc9c63948e"
  end

  php_extension "ftdi", series: "8.6", php: "shivammathur/php/php@8.6-zts", zts: true,
                priority: 30, configure: ["--enable-ftdi"], requires: []

  depends_on "libftdi"
  depends_on "libusb"
end
