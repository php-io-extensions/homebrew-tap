# typed: false
# frozen_string_literal: true

# Written by extensions/formula.rb from php-io-extensions/multicurl. Not edited by hand.
# Homebrew also loads the copy of this file kept with the installed formula, so the path starts at the tap
require Tap.fetch("php-io-extensions/tap").path.join("Abstract/php-io-extension").to_s

class Php85ZtsMulticurl < PhpIoExtension
  desc "libcurl's multi socket API bound 1:1 into PHP on top of ext-curl handles, for PHP 8.5, thread safe (ZTS)"
  homepage "https://github.com/php-io-extensions/multicurl"
  url "https://github.com/php-io-extensions/multicurl/archive/c87c6db031814e3034f9c4d9e4a192cb49d327ce.tar.gz"
  version "0.12.0"
  sha256 "662b7ce63e1da6830a7f8bec4d3b415012b51c5a62d4e6b75ff09097245ba012"
  license "MIT"

  bottle do
    root_url "https://github.com/php-io-extensions/homebrew-tap/releases/download/multicurl-0.12.0"
    sha256 cellar: :any_skip_relocation, arm64_tahoe:   "c56db8cd0b4a33894dbf535e0ef73463680b3ea88d5a55f585b9afd2d38bbfac"
    sha256 cellar: :any_skip_relocation, arm64_sequoia: "d8f6e5c5ad938da07f3fb59fe8bd23825a01d8aa14827a2fd7c50dc308ec8451"
  end

  php_extension "multicurl", series: "8.5", php: "shivammathur/php/php@8.5-zts", zts: true,
                priority: 40, configure: ["--enable-multicurl"], requires: ["curl"]

  depends_on "curl" => :build
end
