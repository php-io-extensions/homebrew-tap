# typed: false
# frozen_string_literal: true

# Written by extensions/formula.rb from php-io-extensions/fontconfig. Not edited by hand.
# The tap's copy, beside this file. Homebrew also loads the copy of this file kept with the installed
# formula, which has none beside it: that one takes the published tap's.
abstract = File.expand_path("../Abstract/php-io-extension.rb", __dir__)
require File.exist?(abstract) ? abstract : Tap.fetch("php-io-extensions/tap").path.join("Abstract/php-io-extension").to_s

class Php86ZtsFontconfig < PhpIoExtension
  desc "1:1 PHP bindings of fontconfig: configuration, patterns, font matching, sorting and listing, character and language sets, caches, and the fcfreetype calls over ext-freetype faces when it is loaded, for PHP 8.6, thread safe (ZTS)"
  homepage "https://github.com/php-io-extensions/fontconfig"
  url "https://github.com/php-io-extensions/fontconfig/archive/2e20ff15e9792a95b8876519d9027e22e1384588.tar.gz"
  version "0.12.1"
  sha256 "e92319f9fbb38576ef2319fbb1db6b34fc882bb482e48b021599eac9c9a96ccd"
  license "MIT"

  bottle do
    root_url "https://github.com/php-io-extensions/homebrew-tap/releases/download/fontconfig-0.12.1"
    sha256 cellar: :any, arm64_tahoe:   "e74e14a77c13d6ead80ae867aa367e82693e5c71c3d828a8958a43ed879385c3"
    sha256 cellar: :any, arm64_sequoia: "b39100512cc194215cd2c1ba76b7b35c886a852804980aeceb1477b77f5073fd"
  end

  php_extension "fontconfig", series: "8.6", php: "shivammathur/php/php@8.6-zts", zts: true,
                priority: 30, configure: ["--enable-fontconfig"], requires: []

  depends_on "freetype" => :build

  depends_on "fontconfig"
end
