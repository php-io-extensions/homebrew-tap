# typed: false
# frozen_string_literal: true

# Written by extensions/formula.rb from php-io-extensions/posi. Not edited by hand.
# Homebrew also loads the copy of this file kept with the installed formula, so the path starts at the tap
require Tap.fetch("php-io-extensions/tap").path.join("Abstract/php-io-extension").to_s

class Php86Posi < PhpIoExtension
  desc "PHP bindings of POSIX descriptors, paths, processes and termios, with native buffers for ioctl() structs, for PHP 8.6"
  homepage "https://github.com/php-io-extensions/posi"
  url "https://github.com/php-io-extensions/posi/archive/b2a56db89bef36bc38584d191ad94ac907a9dbbe.tar.gz"
  version "0.12.0"
  sha256 "8b92b05feedc01ba4b316b126e68c6e5bd97789edcad281c92daabf4751f2174"
  license "MIT"

  bottle do
    root_url "https://github.com/php-io-extensions/homebrew-tap/releases/download/posi-0.12.0"
    sha256 cellar: :any_skip_relocation, arm64_tahoe:   "a0fa5b203e5fb73412ea42a9e6e32425c9c3131d4405bd53d8d2c11fbbb79ccf"
    sha256 cellar: :any_skip_relocation, arm64_sequoia: "e718413a342eb6453392d372ebf5587280cd066c915543eaee8a9e2de41e894c"
  end

  php_extension "posi", series: "8.6", php: "php", zts: false,
                priority: 30, configure: ["--enable-posi"], requires: ["posix"]
end
