# typed: false
# frozen_string_literal: true

# Written by extensions/formula.rb from php-io-extensions/avkit. Not edited by hand.
# The tap's copy, beside this file. Homebrew also loads the copy of this file kept with the installed
# formula, which has none beside it: that one takes the published tap's.
abstract = File.expand_path("../Abstract/php-io-extension.rb", __dir__)
require File.exist?(abstract) ? abstract : Tap.fetch("php-io-extensions/tap").path.join("Abstract/php-io-extension").to_s

class Php84Avkit < PhpIoExtension
  desc "1:1 PHP bindings of AVFoundation, AVFAudio, AVKit, CoreMedia and CoreVideo, as classes and functions named after their native counterparts, for PHP 8.4"
  homepage "https://github.com/php-io-extensions/avkit"
  url "https://github.com/php-io-extensions/avkit/archive/7c4be03cb613d15f3869942214e80229af2e7ab4.tar.gz"
  version "0.12.0"
  sha256 "100091095756fac66e8d1bdd16c5b683430597ffead421dd6a0fc0637f380bfc"
  license "MIT"

  bottle do
    root_url "https://github.com/php-io-extensions/homebrew-tap/releases/download/avkit-0.12.0"
    sha256 cellar: :any_skip_relocation, arm64_tahoe:   "cba374b66b8538f7cefcf0109fd9ac42f6cad9accae743494ac1048cffa8e740"
    sha256 cellar: :any_skip_relocation, arm64_sequoia: "5515c18923e1724834e289e9e91b622f95d9b3331e7e7f3000a6e0c1e4737d2c"
  end

  php_extension "avkit", series: "8.4", php: "php@8.4", zts: false,
                priority: 30, configure: ["--enable-avkit"], requires: []
end
