# typed: false
# frozen_string_literal: true

# Written by extensions/formula.rb from php-io-extensions/fontconfig. Not edited by hand.
# The tap's copy, beside this file. Homebrew also loads the copy of this file kept with the installed
# formula, which has none beside it: that one takes the published tap's.
abstract = File.expand_path("../Abstract/php-io-extension.rb", __dir__)
require File.exist?(abstract) ? abstract : Tap.fetch("php-io-extensions/tap").path.join("Abstract/php-io-extension").to_s

class Php85Fontconfig < PhpIoExtension
  desc "1:1 PHP bindings of fontconfig: configuration, patterns, font matching, sorting and listing, character and language sets, caches, and the fcfreetype calls over ext-freetype faces when it is loaded, for PHP 8.5"
  homepage "https://github.com/php-io-extensions/fontconfig"
  url "https://github.com/php-io-extensions/fontconfig/archive/2e20ff15e9792a95b8876519d9027e22e1384588.tar.gz"
  version "0.12.1"
  sha256 "e92319f9fbb38576ef2319fbb1db6b34fc882bb482e48b021599eac9c9a96ccd"
  license "MIT"

  bottle do
    root_url "https://github.com/php-io-extensions/homebrew-tap/releases/download/fontconfig-0.12.1"
    sha256 cellar: :any, arm64_tahoe:   "32766873b4afb3ac98ca8012c4e9a8b7b262aae6a7a0a8167bdf2bb1fb5071c6"
    sha256 cellar: :any, arm64_sequoia: "d50b6f87e7e614f5f435a3933412e225148fbaea1e106e9bbb50020be1b1357c"
  end

  php_extension "fontconfig", series: "8.5", php: "php@8.5", zts: false,
                priority: 30, configure: ["--enable-fontconfig"], requires: []

  depends_on "freetype" => :build

  depends_on "fontconfig"
end
