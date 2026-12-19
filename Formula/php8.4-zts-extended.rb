# typed: false
# frozen_string_literal: true

# Written by repo/sets.rb from sets/extended. Not edited by hand.
class Php84ZtsExtended < Formula
  desc "I/O and concurrency extensions, for PHP 8.4, thread safe (ZTS)"
  homepage "https://github.com/php-io-extensions/homebrew-tap"
  url "https://github.com/php-io-extensions/homebrew-tap/releases/download/set-extended-1/extended"
  version "1"
  sha256 "9af3223d363e41f1a37a9411b22689543c5e5ee6418dc5d0b39e3652509c6657"

  depends_on :macos
  depends_on "php-io-extensions/tap/php8.4-zts-parallel"
  depends_on "php-io-extensions/tap/php8.4-zts-kqueue"
  depends_on "php-io-extensions/tap/php8.4-zts-multicurl"
  depends_on "php-io-extensions/tap/php8.4-zts-posi"

  def install
    # A formula has to install something: the list it was made from
    prefix.install "extended"
  end

  test do
    modules = shell_output("#{Formula["shivammathur/php/php@8.4-zts"].opt_bin}/php -m")
    ["parallel", "kqueue", "multicurl", "posi"].each { |extension| assert_match(/^#{extension}$/i, modules) }
  end
end
