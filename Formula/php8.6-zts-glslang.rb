# typed: false
# frozen_string_literal: true

# Written by extensions/formula.rb from php-io-extensions/glslang. Not edited by hand.
# The tap's copy, beside this file. Homebrew also loads the copy of this file kept with the installed
# formula, which has none beside it: that one takes the published tap's.
abstract = File.expand_path("../Abstract/php-io-extension.rb", __dir__)
require File.exist?(abstract) ? abstract : Tap.fetch("php-io-extensions/tap").path.join("Abstract/php-io-extension").to_s

class Php86ZtsGlslang < PhpIoExtension
  desc "1:1 PHP bindings of glslang's C API: GLSL and HLSL compiled to SPIR-V, for PHP 8.6, thread safe (ZTS)"
  homepage "https://github.com/php-io-extensions/glslang"
  url "https://github.com/php-io-extensions/glslang/archive/a554b8f2df151d05018812ad62c2b122751f67ad.tar.gz"
  version "0.12.0"
  sha256 "d64e97db8a6357dfdf66c29cecd6db91fb48e192e4b7a035a11a547a213fd545"
  license "MIT"

  bottle do
    root_url "https://github.com/php-io-extensions/homebrew-tap/releases/download/glslang-0.12.0"
    sha256 cellar: :any, arm64_tahoe:   "1e2b5161a73cce5a5864b9f139ce04476b387c0323d3b04d4d21690b612456e6"
    sha256 cellar: :any, arm64_sequoia: "2289d33c816b4a4b5226a646e3c3a01f398957e4c7328babcf874185a123bef6"
  end

  php_extension "glslang", series: "8.6", php: "shivammathur/php/php@8.6-zts", zts: true,
                priority: 30, configure: ["--enable-glslang"], requires: []

  depends_on "glslang"
end
