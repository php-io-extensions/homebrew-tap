# typed: false
# frozen_string_literal: true

# Written by extensions/formula.rb from php-io-extensions/posi. Not edited by hand.
# Homebrew also loads the copy of this file kept with the installed formula, so the path starts at the tap
require Tap.fetch("php-io-extensions/tap").path.join("Abstract/php-io-extension").to_s

class Php84ZtsPosi < PhpIoExtension
  desc "PHP bindings of POSIX descriptors, paths, processes and termios, with native buffers for ioctl() structs, for PHP 8.4, thread safe (ZTS)"
  homepage "https://github.com/php-io-extensions/posi"
  url "https://github.com/php-io-extensions/posi/archive/b2a56db89bef36bc38584d191ad94ac907a9dbbe.tar.gz"
  version "0.12.0"
  sha256 "8b92b05feedc01ba4b316b126e68c6e5bd97789edcad281c92daabf4751f2174"
  license "MIT"

  bottle do
    root_url "https://github.com/php-io-extensions/homebrew-tap/releases/download/posi-0.12.0"
    sha256 cellar: :any_skip_relocation, arm64_tahoe:   "0f6d34b5ac9a7bcd421e55494843056fcc5bb7636a17262dedc4d616f953fe10"
    sha256 cellar: :any_skip_relocation, arm64_sequoia: "6e6b8c2129844c4f223a2db25ec8b536037dbc8cf6202a5a9d8ead9a3fbe2e67"
  end

  php_extension "posi", series: "8.4", php: "shivammathur/php/php@8.4-zts", zts: true,
                priority: 30, configure: ["--enable-posi"], requires: ["posix"]
end
