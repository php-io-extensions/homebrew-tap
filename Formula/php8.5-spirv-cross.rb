# typed: false
# frozen_string_literal: true

# Written by extensions/formula.rb from php-io-extensions/spirv-cross. Not edited by hand.
# The tap's copy, beside this file. Homebrew also loads the copy of this file kept with the installed
# formula, which has none beside it: that one takes the published tap's.
abstract = File.expand_path("../Abstract/php-io-extension.rb", __dir__)
require File.exist?(abstract) ? abstract : Tap.fetch("php-io-extensions/tap").path.join("Abstract/php-io-extension").to_s

class Php85SpirvCross < PhpIoExtension
  desc "1:1 PHP bindings of SPIRV-Cross's C API: SPIR-V reflected and cross-compiled to MSL, GLSL and HLSL, for PHP 8.5"
  homepage "https://github.com/php-io-extensions/spirv-cross"
  url "https://github.com/php-io-extensions/spirv-cross/archive/6d62ae91dbc215c2491d21940b9878f2a6670d5d.tar.gz"
  version "0.12.0"
  sha256 "542912cce655631fe84dc7ddf374bf49fb4d591c5929d48c0b69b0e626b3da21"
  license "MIT"

  bottle do
    root_url "https://github.com/php-io-extensions/homebrew-tap/releases/download/spirv-cross-0.12.0"
    sha256 cellar: :any, arm64_tahoe:   "aeed7e8953eb39002b8a192716c71bbb24760063a194357ef987ddaa8b4e8ef4"
    sha256 cellar: :any, arm64_sequoia: "ee3fe14156190f3e4c3ae5fa5fc29dbc03f545c43e214bf203c019da083cae25"
  end

  php_extension "spirv_cross", series: "8.5", php: "php@8.5", zts: false,
                priority: 30, configure: ["--enable-spirv-cross"], requires: []

  depends_on "spirv-cross"
end
