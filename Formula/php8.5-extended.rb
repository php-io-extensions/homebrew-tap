# typed: false
# frozen_string_literal: true

# Written by repo/sets.rb from sets/extended. Not edited by hand.
class Php85Extended < Formula
  desc "I/O and concurrency extensions, for PHP 8.5"
  homepage "https://github.com/php-io-extensions/homebrew-tap"
  url "https://github.com/php-io-extensions/homebrew-tap/releases/download/set-extended-1/extended"
  version "1"
  sha256 "9af3223d363e41f1a37a9411b22689543c5e5ee6418dc5d0b39e3652509c6657"

  depends_on :macos
  depends_on "php@8.5" => :test
  depends_on "php-io-extensions/tap/php8.5-kqueue"
  depends_on "php-io-extensions/tap/php8.5-multicurl"
  depends_on "php-io-extensions/tap/php8.5-posi"

  def install
    # A formula has to install something: the list it was made from
    prefix.install "extended"
  end

  test do
    modules = shell_output("#{Formula["php@8.5"].opt_bin}/php -m")
    ["kqueue", "multicurl", "posi"].each { |extension| assert_match(/^#{extension}$/i, modules) }
  end
end
