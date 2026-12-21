# typed: false
# frozen_string_literal: true

# Written by extensions/formula.rb from php-io-extensions/spirv-cross. Not edited by hand.
# The tap's copy, beside this file. Homebrew also loads the copy of this file kept with the installed
# formula, which has none beside it: that one takes the published tap's.
abstract = File.expand_path("../Abstract/php-io-extension.rb", __dir__)
require File.exist?(abstract) ? abstract : Tap.fetch("php-io-extensions/tap").path.join("Abstract/php-io-extension").to_s

class Php84ZtsSpirvCross < PhpIoExtension
  desc "1:1 PHP bindings of SPIRV-Cross's C API: SPIR-V reflected and cross-compiled to MSL, GLSL and HLSL, for PHP 8.4, thread safe (ZTS)"
  homepage "https://github.com/php-io-extensions/spirv-cross"
  url "https://github.com/php-io-extensions/spirv-cross/archive/6d62ae91dbc215c2491d21940b9878f2a6670d5d.tar.gz"
  version "0.12.0"
  sha256 "542912cce655631fe84dc7ddf374bf49fb4d591c5929d48c0b69b0e626b3da21"
  license "MIT"

  bottle do
    root_url "https://github.com/php-io-extensions/homebrew-tap/releases/download/spirv-cross-0.12.0"
    sha256 cellar: :any, arm64_tahoe:   "271a60f88dab82daf9d1632e3194e92c7962fb6579fadd7878d2cb9281179169"
    sha256 cellar: :any, arm64_sequoia: "d596701d90afab0cceef02e748c9244846df1e0ff765da94eb842a67af2acb0a"
  end

  php_extension "spirv_cross", series: "8.4", php: "shivammathur/php/php@8.4-zts", zts: true,
                priority: 30, configure: ["--enable-spirv-cross"], requires: []

  depends_on "spirv-cross"
end
