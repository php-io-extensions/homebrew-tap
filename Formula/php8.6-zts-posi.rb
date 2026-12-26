# typed: false
# frozen_string_literal: true

# Written by extensions/formula.rb from php-io-extensions/posi. Not edited by hand.
# The tap's copy, beside this file. Homebrew also loads the copy of this file kept with the installed
# formula, which has none beside it: that one takes the published tap's.
abstract = File.expand_path("../Abstract/php-io-extension.rb", __dir__)
require File.exist?(abstract) ? abstract : Tap.fetch("php-io-extensions/tap").path.join("Abstract/php-io-extension").to_s

class Php86ZtsPosi < PhpIoExtension
  desc "PHP bindings of POSIX descriptors, paths, processes and termios, with native buffers for ioctl() structs, for PHP 8.6, thread safe (ZTS)"
  homepage "https://github.com/php-io-extensions/posi"
  url "https://github.com/php-io-extensions/posi/archive/373049ab534d8805844856e6a6742359e6f37b14.tar.gz"
  version "0.12.1"
  sha256 "acb625504b4e74362309f1d1230e57982baf2841a968df5044e762105ca6729c"
  license "MIT"

  bottle do
    root_url "https://github.com/php-io-extensions/homebrew-tap/releases/download/posi-0.12.1"
    sha256 cellar: :any_skip_relocation, arm64_sequoia: "06fe5378989fad522f47b42eb47090d60beb22d19146c6719b83995ba650e3a4"
  end

  php_extension "posi", series: "8.6", php: "shivammathur/php/php@8.6-zts", zts: true,
                priority: 30, configure: ["--enable-posi"], requires: ["posix"]
end
