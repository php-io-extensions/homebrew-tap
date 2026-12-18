# typed: false
# frozen_string_literal: true

# Written by extensions/formula.rb from php-io-extensions/multicurl. Not edited by hand.
# Homebrew also loads the copy of this file kept with the installed formula, so the path starts at the tap
require Tap.fetch("php-io-extensions/tap").path.join("Abstract/php-io-extension").to_s

class Php86ZtsMulticurl < PhpIoExtension
  desc "libcurl's multi socket API bound 1:1 into PHP on top of ext-curl handles, for PHP 8.6, thread safe (ZTS)"
  homepage "https://github.com/php-io-extensions/multicurl"
  url "https://github.com/php-io-extensions/multicurl/archive/c87c6db031814e3034f9c4d9e4a192cb49d327ce.tar.gz"
  version "0.12.0"
  sha256 "662b7ce63e1da6830a7f8bec4d3b415012b51c5a62d4e6b75ff09097245ba012"
  license "MIT"

  bottle do
    root_url "https://github.com/php-io-extensions/homebrew-tap/releases/download/multicurl-0.12.0"
    sha256 cellar: :any_skip_relocation, arm64_tahoe:   "e84c218e0bfdaf18198322efa719b64fe8d58e73d0e605b22fbe3f06566aa7a0"
    sha256 cellar: :any_skip_relocation, arm64_sequoia: "5406e85f8cf536a658e64f062746756f5e1335e501ff23f8bcdf1de111bd6d36"
  end

  php_extension "multicurl", series: "8.6", php: "shivammathur/php/php@8.6-zts", zts: true,
                priority: 40, configure: ["--enable-multicurl"], requires: ["curl"]

  depends_on "curl" => :build
end
