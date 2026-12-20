# typed: false
# frozen_string_literal: true

# Written by extensions/formula.rb from php-io-extensions/blend2d. Not edited by hand.
# The tap's copy, beside this file. Homebrew also loads the copy of this file kept with the installed
# formula, which has none beside it: that one takes the published tap's.
abstract = File.expand_path("../Abstract/php-io-extension.rb", __dir__)
require File.exist?(abstract) ? abstract : Tap.fetch("php-io-extensions/tap").path.join("Abstract/php-io-extension").to_s

class Php86Blend2d < PhpIoExtension
  desc "1:1 PHP bindings of Blend2D 0.22.0's C API, a 2D vector graphics engine with JIT-compiled pipelines (paths, strokes, gradients, patterns, images, fonts and text, PNG/JPEG/BMP/QOI codecs, multi-threaded rendering), compiled into the extension with the asmjit it embeds, for PHP 8.6"
  homepage "https://github.com/php-io-extensions/blend2d"
  url "https://github.com/php-io-extensions/blend2d/archive/8132b8c828d2f3a9da24afbf266f44064e550bfa.tar.gz"
  version "0.12.1"
  sha256 "ffceb2627be3fc06706f0996e569aef0e2ed0695724a95c068e3e9760278f491"
  license "MIT"

  bottle do
    root_url "https://github.com/php-io-extensions/homebrew-tap/releases/download/blend2d-0.12.1"
    sha256 cellar: :any_skip_relocation, arm64_tahoe:   "4c0ae2df6af1b695408599133ccd5879db0b5c4017063e1f4d04bcb102495003"
    sha256 cellar: :any_skip_relocation, arm64_sequoia: "ed17d30151ec7290f4b0cf118dfe62e08af2badd4494a2e22fb6dd62ba78c675"
  end

  php_extension "blend2d", series: "8.6", php: "php", zts: false,
                priority: 30, configure: ["--enable-blend2d"], requires: []
end
