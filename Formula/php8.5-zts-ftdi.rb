# typed: false
# frozen_string_literal: true

# Written by extensions/formula.rb from php-io-extensions/ftdi. Not edited by hand.
# The tap's copy, beside this file. Homebrew also loads the copy of this file kept with the installed
# formula, which has none beside it: that one takes the published tap's.
abstract = File.expand_path("../Abstract/php-io-extension.rb", __dir__)
require File.exist?(abstract) ? abstract : Tap.fetch("php-io-extensions/tap").path.join("Abstract/php-io-extension").to_s

class Php85ZtsFtdi < PhpIoExtension
  desc "PHP bindings of libftdi1: FTDI USB devices, MPSSE, async transfers and EEPROM, for PHP 8.5, thread safe (ZTS)"
  homepage "https://github.com/php-io-extensions/ftdi"
  url "https://github.com/php-io-extensions/ftdi/archive/2a83296ca5a212f8030c8a90b6ab9b70d418cb76.tar.gz"
  version "0.12.0"
  sha256 "81ad7899f484a120805bf88d9a90ee6e82236a5b036606bd1e1d8ee5d7eb2796"
  license "MIT"

  bottle do
    root_url "https://github.com/php-io-extensions/homebrew-tap/releases/download/ftdi-0.12.0"
    sha256 cellar: :any, arm64_tahoe:   "d6ae0bbb72d52ed6db4ae5319b233669ca0a971746a9a4126306c0e93c04b08c"
    sha256 cellar: :any, arm64_sequoia: "56de1b7930015084f4842864557155ef4e15224c51458da68d6f3ad5be979997"
  end

  php_extension "ftdi", series: "8.5", php: "shivammathur/php/php@8.5-zts", zts: true,
                priority: 30, configure: ["--enable-ftdi"], requires: []

  depends_on "libftdi"
  depends_on "libusb"
end
