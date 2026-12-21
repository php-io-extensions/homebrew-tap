# typed: false
# frozen_string_literal: true

# Written by extensions/formula.rb from php-io-extensions/glslang. Not edited by hand.
# The tap's copy, beside this file. Homebrew also loads the copy of this file kept with the installed
# formula, which has none beside it: that one takes the published tap's.
abstract = File.expand_path("../Abstract/php-io-extension.rb", __dir__)
require File.exist?(abstract) ? abstract : Tap.fetch("php-io-extensions/tap").path.join("Abstract/php-io-extension").to_s

class Php85ZtsGlslang < PhpIoExtension
  desc "1:1 PHP bindings of glslang's C API: GLSL and HLSL compiled to SPIR-V, for PHP 8.5, thread safe (ZTS)"
  homepage "https://github.com/php-io-extensions/glslang"
  url "https://github.com/php-io-extensions/glslang/archive/a554b8f2df151d05018812ad62c2b122751f67ad.tar.gz"
  version "0.12.0"
  sha256 "d64e97db8a6357dfdf66c29cecd6db91fb48e192e4b7a035a11a547a213fd545"
  license "MIT"

  bottle do
    root_url "https://github.com/php-io-extensions/homebrew-tap/releases/download/glslang-0.12.0"
    sha256 cellar: :any, arm64_tahoe:   "54559bc3bb6286ee8882b1c0b5de6617dcf3cc0c47e1a3a3d65b378b78dc1a04"
    sha256 cellar: :any, arm64_sequoia: "25e5e55fe576b78a40e63f96be1e6ab0708ed9d92f572835d643843bd00157a2"
  end

  php_extension "glslang", series: "8.5", php: "shivammathur/php/php@8.5-zts", zts: true,
                priority: 30, configure: ["--enable-glslang"], requires: []

  depends_on "glslang"
end
