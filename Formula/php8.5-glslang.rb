# typed: false
# frozen_string_literal: true

# Written by extensions/formula.rb from php-io-extensions/glslang. Not edited by hand.
# The tap's copy, beside this file. Homebrew also loads the copy of this file kept with the installed
# formula, which has none beside it: that one takes the published tap's.
abstract = File.expand_path("../Abstract/php-io-extension.rb", __dir__)
require File.exist?(abstract) ? abstract : Tap.fetch("php-io-extensions/tap").path.join("Abstract/php-io-extension").to_s

class Php85Glslang < PhpIoExtension
  desc "1:1 PHP bindings of glslang's C API: GLSL and HLSL compiled to SPIR-V, for PHP 8.5"
  homepage "https://github.com/php-io-extensions/glslang"
  url "https://github.com/php-io-extensions/glslang/archive/bbdb8d786da250ff93d6622e61ef62601e9e8fd0.tar.gz"
  version "0.12.1"
  sha256 "1b6c4c1842a739b9feb7197e6a522452e7c7fe5a00f5af5abb7eaf1972f1943d"
  license "MIT"

  bottle do
    root_url "https://github.com/php-io-extensions/homebrew-tap/releases/download/glslang-0.12.1"
    sha256 cellar: :any, arm64_sequoia: "b17b22f0a524c3073ae36964f52ed7d9ba5805edb9e20543fee0c0b98e603f73"
  end

  php_extension "glslang", series: "8.5", php: "php@8.5", zts: false,
                priority: 30, configure: ["--enable-glslang"], requires: []

  depends_on "glslang"
end
