# typed: false
# frozen_string_literal: true

# Written by extensions/formula.rb from php-io-extensions/posi. Not edited by hand.
# Homebrew also loads the copy of this file kept with the installed formula, so the path starts at the tap
require Tap.fetch("php-io-extensions/tap").path.join("Abstract/php-io-extension").to_s

class Php85ZtsPosi < PhpIoExtension
  desc "PHP bindings of POSIX descriptors, paths, processes and termios, with native buffers for ioctl() structs, for PHP 8.5, thread safe (ZTS)"
  homepage "https://github.com/php-io-extensions/posi"
  url "https://github.com/php-io-extensions/posi/archive/b2a56db89bef36bc38584d191ad94ac907a9dbbe.tar.gz"
  version "0.12.0"
  sha256 "8b92b05feedc01ba4b316b126e68c6e5bd97789edcad281c92daabf4751f2174"
  license "MIT"

  bottle do
    root_url "https://github.com/php-io-extensions/homebrew-tap/releases/download/posi-0.12.0"
    sha256 cellar: :any_skip_relocation, arm64_tahoe:   "177cfc26175679f5cc2f41643555e048a7c9e9f7410dcfe2f1cb6be62c33b096"
    sha256 cellar: :any_skip_relocation, arm64_sequoia: "480907a266c19032078b3c4386615c447c217b0e4ac11f3de758accc03a7aea3"
  end

  php_extension "posi", series: "8.5", php: "shivammathur/php/php@8.5-zts", zts: true,
                priority: 30, configure: ["--enable-posi"], requires: ["posix"]
end
