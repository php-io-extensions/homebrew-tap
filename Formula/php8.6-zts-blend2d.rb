# typed: false
# frozen_string_literal: true

# Written by extensions/formula.rb from php-io-extensions/blend2d. Not edited by hand.
# The tap's copy, beside this file. Homebrew also loads the copy of this file kept with the installed
# formula, which has none beside it: that one takes the published tap's.
abstract = File.expand_path("../Abstract/php-io-extension.rb", __dir__)
require File.exist?(abstract) ? abstract : Tap.fetch("php-io-extensions/tap").path.join("Abstract/php-io-extension").to_s

class Php86ZtsBlend2d < PhpIoExtension
  desc "1:1 PHP bindings of Blend2D 0.22.0's C API, a 2D vector graphics engine with JIT-compiled pipelines (paths, strokes, gradients, patterns, images, fonts and text, PNG/JPEG/BMP/QOI codecs, multi-threaded rendering), compiled into the extension with the asmjit it embeds, for PHP 8.6, thread safe (ZTS)"
  homepage "https://github.com/php-io-extensions/blend2d"
  url "https://github.com/php-io-extensions/blend2d/archive/1ee2ffb527537331faa9ea86cb5dff3921f33d85.tar.gz"
  version "0.12.0"
  sha256 "06f1d50458463462507f966dda0e2a7cb4db3d1224e0fba55c0f89458d05def4"
  license "MIT"

  bottle do
    root_url "https://github.com/php-io-extensions/homebrew-tap/releases/download/blend2d-0.12.0"
    sha256 cellar: :any_skip_relocation, arm64_tahoe:   "9eff23084549c6eaf595801681b4f93ba27088832e8dd57e359f776c7749e4b9"
    sha256 cellar: :any_skip_relocation, arm64_sequoia: "c6be27f13f9b4331b5521fcf857e799a8798b1f0cc97c7f0c53c34fa5a8798d6"
  end

  php_extension "blend2d", series: "8.6", php: "shivammathur/php/php@8.6-zts", zts: true,
                priority: 30, configure: ["--enable-blend2d"], requires: []
end
