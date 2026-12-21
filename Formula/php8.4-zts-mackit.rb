# typed: false
# frozen_string_literal: true

# Written by repo/sets.rb from sets/mackit. Not edited by hand.
class Php84ZtsMackit < Formula
  desc "macOS UI, media, graphics and POSIX extensions, for PHP 8.4, thread safe (ZTS)"
  homepage "https://github.com/php-io-extensions/homebrew-tap"
  url "https://github.com/php-io-extensions/homebrew-tap/releases/download/set-mackit-1/mackit"
  version "1"
  sha256 "58b0371849ba567c1d2d1eebf5bd9d54a7f5a72183a185926537589d8a7bbca4"

  depends_on :macos
  depends_on "php-io-extensions/tap/php8.4-zts-appkit"
  depends_on "php-io-extensions/tap/php8.4-zts-avkit"
  depends_on "php-io-extensions/tap/php8.4-zts-metal"
  depends_on "php-io-extensions/tap/php8.4-zts-posi"
  depends_on "php-io-extensions/tap/php8.4-zts-spirv-cross"

  def install
    # A formula has to install something: the list it was made from
    prefix.install "mackit"
  end

  test do
    modules = shell_output("#{Formula["shivammathur/php/php@8.4-zts"].opt_bin}/php -m")
    ["appkit", "avkit", "metal", "posi", "spirv_cross"].each { |extension| assert_match(/^#{extension}$/i, modules) }
  end
end
