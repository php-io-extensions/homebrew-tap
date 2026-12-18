# typed: false
# frozen_string_literal: true

# Written by extensions/formula.rb from php-io-extensions/posi. Not edited by hand.
# Homebrew also loads the copy of this file kept with the installed formula, so the path starts at the tap
require Tap.fetch("php-io-extensions/tap").path.join("Abstract/php-io-extension").to_s

class Php84Posi < PhpIoExtension
  desc "PHP bindings of POSIX descriptors, paths, processes and termios, with native buffers for ioctl() structs, for PHP 8.4"
  homepage "https://github.com/php-io-extensions/posi"
  url "https://github.com/php-io-extensions/posi/archive/b2a56db89bef36bc38584d191ad94ac907a9dbbe.tar.gz"
  version "0.12.0"
  sha256 "8b92b05feedc01ba4b316b126e68c6e5bd97789edcad281c92daabf4751f2174"
  license "MIT"

  bottle do
    root_url "https://github.com/php-io-extensions/homebrew-tap/releases/download/posi-0.12.0"
    sha256 cellar: :any_skip_relocation, arm64_tahoe:   "defa5567f40cc19bf477f0adb8de72765bd8569130aab0e7510137a0695df514"
    sha256 cellar: :any_skip_relocation, arm64_sequoia: "daa95ead7b62eb8a21c9be141e1964b8eaae0535badf08b528fb439c17b0d846"
  end

  php_extension "posi", series: "8.4", php: "php@8.4", zts: false,
                priority: 30, configure: ["--enable-posi"], requires: ["posix"]
end
