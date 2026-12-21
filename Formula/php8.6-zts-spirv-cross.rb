# typed: false
# frozen_string_literal: true

# Written by extensions/formula.rb from php-io-extensions/spirv-cross. Not edited by hand.
# The tap's copy, beside this file. Homebrew also loads the copy of this file kept with the installed
# formula, which has none beside it: that one takes the published tap's.
abstract = File.expand_path("../Abstract/php-io-extension.rb", __dir__)
require File.exist?(abstract) ? abstract : Tap.fetch("php-io-extensions/tap").path.join("Abstract/php-io-extension").to_s

class Php86ZtsSpirvCross < PhpIoExtension
  desc "1:1 PHP bindings of SPIRV-Cross's C API: SPIR-V reflected and cross-compiled to MSL, GLSL and HLSL, for PHP 8.6, thread safe (ZTS)"
  homepage "https://github.com/php-io-extensions/spirv-cross"
  url "https://github.com/php-io-extensions/spirv-cross/archive/6d62ae91dbc215c2491d21940b9878f2a6670d5d.tar.gz"
  version "0.12.0"
  sha256 "542912cce655631fe84dc7ddf374bf49fb4d591c5929d48c0b69b0e626b3da21"
  license "MIT"

  bottle do
    root_url "https://github.com/php-io-extensions/homebrew-tap/releases/download/spirv-cross-0.12.0"
    sha256 cellar: :any, arm64_tahoe:   "098c50e9ea911f22d4d101cc8263021fb2b7d0d19136f81c4607c6307852ab78"
    sha256 cellar: :any, arm64_sequoia: "e53a15b686683087d2fb26708d2cafc773300ee9946ab2e8cd404d59d2dd94c2"
  end

  php_extension "spirv_cross", series: "8.6", php: "shivammathur/php/php@8.6-zts", zts: true,
                priority: 30, configure: ["--enable-spirv-cross"], requires: []

  depends_on "spirv-cross"
end
