# typed: false
# frozen_string_literal: true

# Written by extensions/formula.rb from php-io-extensions/glslang. Not edited by hand.
# The tap's copy, beside this file. Homebrew also loads the copy of this file kept with the installed
# formula, which has none beside it: that one takes the published tap's.
abstract = File.expand_path("../Abstract/php-io-extension.rb", __dir__)
require File.exist?(abstract) ? abstract : Tap.fetch("php-io-extensions/tap").path.join("Abstract/php-io-extension").to_s

class Php84ZtsGlslang < PhpIoExtension
  desc "1:1 PHP bindings of glslang's C API: GLSL and HLSL compiled to SPIR-V, for PHP 8.4, thread safe (ZTS)"
  homepage "https://github.com/php-io-extensions/glslang"
  url "https://github.com/php-io-extensions/glslang/archive/a554b8f2df151d05018812ad62c2b122751f67ad.tar.gz"
  version "0.12.0"
  sha256 "d64e97db8a6357dfdf66c29cecd6db91fb48e192e4b7a035a11a547a213fd545"
  license "MIT"

  bottle do
    root_url "https://github.com/php-io-extensions/homebrew-tap/releases/download/glslang-0.12.0"
    sha256 cellar: :any, arm64_tahoe:   "15fc7f2713697dccbfe76916c6c72920fa0ebb694558b21c7821f55a387a8e9c"
    sha256 cellar: :any, arm64_sequoia: "93e6dfc9dd56239427217fefe884bbd8e67cefdcad04e804b9aa12494eb15511"
  end

  php_extension "glslang", series: "8.4", php: "shivammathur/php/php@8.4-zts", zts: true,
                priority: 30, configure: ["--enable-glslang"], requires: []

  depends_on "glslang"
end
