# typed: false
# frozen_string_literal: true

# Written by extensions/formula.rb from php-io-extensions/fontconfig. Not edited by hand.
# The tap's copy, beside this file. Homebrew also loads the copy of this file kept with the installed
# formula, which has none beside it: that one takes the published tap's.
abstract = File.expand_path("../Abstract/php-io-extension.rb", __dir__)
require File.exist?(abstract) ? abstract : Tap.fetch("php-io-extensions/tap").path.join("Abstract/php-io-extension").to_s

class Php86Fontconfig < PhpIoExtension
  desc "1:1 PHP bindings of fontconfig: configuration, patterns, font matching, sorting and listing, character and language sets, caches, and the fcfreetype calls over ext-freetype faces when it is loaded, for PHP 8.6"
  homepage "https://github.com/php-io-extensions/fontconfig"
  url "https://github.com/php-io-extensions/fontconfig/archive/2e20ff15e9792a95b8876519d9027e22e1384588.tar.gz"
  version "0.12.1"
  sha256 "e92319f9fbb38576ef2319fbb1db6b34fc882bb482e48b021599eac9c9a96ccd"
  license "MIT"

  bottle do
    root_url "https://github.com/php-io-extensions/homebrew-tap/releases/download/fontconfig-0.12.1"
    sha256 cellar: :any, arm64_tahoe:   "7d29547b8e56f514f125382f05d19eb8a67be2ed22a2dc91956685f30cccbda4"
    sha256 cellar: :any, arm64_sequoia: "a9592f282032bf03d791341f95e695cc0fbd5f510f7d08ab5630b10055ac4fd2"
  end

  php_extension "fontconfig", series: "8.6", php: "php", zts: false,
                priority: 30, configure: ["--enable-fontconfig"], requires: []

  depends_on "freetype" => :build

  depends_on "fontconfig"
end
