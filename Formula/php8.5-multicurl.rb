# typed: false
# frozen_string_literal: true

# Written by extensions/formula.rb from php-io-extensions/multicurl. Not edited by hand.
# Homebrew also loads the copy of this file kept with the installed formula, so the path starts at the tap
require Tap.fetch("php-io-extensions/tap").path.join("Abstract/php-io-extension").to_s

class Php85Multicurl < PhpIoExtension
  desc "libcurl's multi socket API bound 1:1 into PHP on top of ext-curl handles, for PHP 8.5"
  homepage "https://github.com/php-io-extensions/multicurl"
  url "https://github.com/php-io-extensions/multicurl/archive/c87c6db031814e3034f9c4d9e4a192cb49d327ce.tar.gz"
  version "0.12.0"
  sha256 "662b7ce63e1da6830a7f8bec4d3b415012b51c5a62d4e6b75ff09097245ba012"
  license "MIT"

  bottle do
    root_url "https://github.com/php-io-extensions/homebrew-tap/releases/download/multicurl-0.12.0"
    sha256 cellar: :any_skip_relocation, arm64_tahoe:   "1a1651b3008e923e41897dd2bd836ba7fa5117d7e52a3be1fe2f0551b67cd2cc"
    sha256 cellar: :any_skip_relocation, arm64_sequoia: "580d73c2c82939b01326d502bb0771001344f4eca5a80d56e2cd241fd17ba554"
  end

  php_extension "multicurl", series: "8.5", php: "php@8.5", zts: false,
                priority: 40, configure: ["--enable-multicurl"], requires: ["curl"]

  depends_on "curl" => :build
end
