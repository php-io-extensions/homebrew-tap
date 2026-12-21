# typed: false
# frozen_string_literal: true

# Written by extensions/formula.rb from php-io-extensions/spirv-cross. Not edited by hand.
# The tap's copy, beside this file. Homebrew also loads the copy of this file kept with the installed
# formula, which has none beside it: that one takes the published tap's.
abstract = File.expand_path("../Abstract/php-io-extension.rb", __dir__)
require File.exist?(abstract) ? abstract : Tap.fetch("php-io-extensions/tap").path.join("Abstract/php-io-extension").to_s

class Php85ZtsSpirvCross < PhpIoExtension
  desc "1:1 PHP bindings of SPIRV-Cross's C API: SPIR-V reflected and cross-compiled to MSL, GLSL and HLSL, for PHP 8.5, thread safe (ZTS)"
  homepage "https://github.com/php-io-extensions/spirv-cross"
  url "https://github.com/php-io-extensions/spirv-cross/archive/6d62ae91dbc215c2491d21940b9878f2a6670d5d.tar.gz"
  version "0.12.0"
  sha256 "542912cce655631fe84dc7ddf374bf49fb4d591c5929d48c0b69b0e626b3da21"
  license "MIT"

  bottle do
    root_url "https://github.com/php-io-extensions/homebrew-tap/releases/download/spirv-cross-0.12.0"
    sha256 cellar: :any, arm64_tahoe:   "e0650d9ce7e6395123fa399a439e7dfe7b1b0c7e35a751dbd9bd208a7bd9f676"
    sha256 cellar: :any, arm64_sequoia: "47b27c0633d2e02f6dd7dc01b80d68fb990da53dc6eada8b9198fe2b089552d9"
  end

  php_extension "spirv_cross", series: "8.5", php: "shivammathur/php/php@8.5-zts", zts: true,
                priority: 30, configure: ["--enable-spirv-cross"], requires: []

  depends_on "spirv-cross"
end
