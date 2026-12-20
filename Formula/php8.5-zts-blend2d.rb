# typed: false
# frozen_string_literal: true

# Written by extensions/formula.rb from php-io-extensions/blend2d. Not edited by hand.
# The tap's copy, beside this file. Homebrew also loads the copy of this file kept with the installed
# formula, which has none beside it: that one takes the published tap's.
abstract = File.expand_path("../Abstract/php-io-extension.rb", __dir__)
require File.exist?(abstract) ? abstract : Tap.fetch("php-io-extensions/tap").path.join("Abstract/php-io-extension").to_s

class Php85ZtsBlend2d < PhpIoExtension
  desc "1:1 PHP bindings of Blend2D 0.22.0's C API, a 2D vector graphics engine with JIT-compiled pipelines (paths, strokes, gradients, patterns, images, fonts and text, PNG/JPEG/BMP/QOI codecs, multi-threaded rendering), compiled into the extension with the asmjit it embeds, for PHP 8.5, thread safe (ZTS)"
  homepage "https://github.com/php-io-extensions/blend2d"
  url "https://github.com/php-io-extensions/blend2d/archive/1ee2ffb527537331faa9ea86cb5dff3921f33d85.tar.gz"
  version "0.12.0"
  sha256 "06f1d50458463462507f966dda0e2a7cb4db3d1224e0fba55c0f89458d05def4"
  license "MIT"

  bottle do
    root_url "https://github.com/php-io-extensions/homebrew-tap/releases/download/blend2d-0.12.0"
    sha256 cellar: :any_skip_relocation, arm64_tahoe:   "a06b1adf0932d1c46680d284074f21ab1ff14764bc08a3d1dd1af271203eeda2"
    sha256 cellar: :any_skip_relocation, arm64_sequoia: "97a8ff302ab10fa037a022f074b4e4e71b2a889a46a6c491c9b33ffbc1f72316"
  end

  php_extension "blend2d", series: "8.5", php: "shivammathur/php/php@8.5-zts", zts: true,
                priority: 30, configure: ["--enable-blend2d"], requires: []
end
