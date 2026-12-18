# typed: false
# frozen_string_literal: true

# Written by extensions/formula.rb from php-io-extensions/posi. Not edited by hand.
# Homebrew also loads the copy of this file kept with the installed formula, so the path starts at the tap
require Tap.fetch("php-io-extensions/tap").path.join("Abstract/php-io-extension").to_s

class Php86ZtsPosi < PhpIoExtension
  desc "PHP bindings of POSIX descriptors, paths, processes and termios, with native buffers for ioctl() structs, for PHP 8.6, thread safe (ZTS)"
  homepage "https://github.com/php-io-extensions/posi"
  url "https://github.com/php-io-extensions/posi/archive/b2a56db89bef36bc38584d191ad94ac907a9dbbe.tar.gz"
  version "0.12.0"
  sha256 "8b92b05feedc01ba4b316b126e68c6e5bd97789edcad281c92daabf4751f2174"
  license "MIT"

  bottle do
    root_url "https://github.com/php-io-extensions/homebrew-tap/releases/download/posi-0.12.0"
    sha256 cellar: :any_skip_relocation, arm64_tahoe:   "1ec9575f5bb9d727a096c65350f2d5046931d5735711e38e1e2dbcba0c8eab1d"
    sha256 cellar: :any_skip_relocation, arm64_sequoia: "fe3176548f5b88b2712b15fb34a76ad92da78d2f8c5870e2bfcfcf5f74e0cacd"
  end

  php_extension "posi", series: "8.6", php: "shivammathur/php/php@8.6-zts", zts: true,
                priority: 30, configure: ["--enable-posi"], requires: ["posix"]
end
