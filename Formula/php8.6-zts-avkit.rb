# typed: false
# frozen_string_literal: true

# Written by extensions/formula.rb from php-io-extensions/avkit. Not edited by hand.
# The tap's copy, beside this file. Homebrew also loads the copy of this file kept with the installed
# formula, which has none beside it: that one takes the published tap's.
abstract = File.expand_path("../Abstract/php-io-extension.rb", __dir__)
require File.exist?(abstract) ? abstract : Tap.fetch("php-io-extensions/tap").path.join("Abstract/php-io-extension").to_s

class Php86ZtsAvkit < PhpIoExtension
  desc "1:1 PHP bindings of AVFoundation, AVFAudio, AVKit, CoreMedia and CoreVideo, as classes and functions named after their native counterparts, for PHP 8.6, thread safe (ZTS)"
  homepage "https://github.com/php-io-extensions/avkit"
  url "https://github.com/php-io-extensions/avkit/archive/7c4be03cb613d15f3869942214e80229af2e7ab4.tar.gz"
  version "0.12.0"
  sha256 "100091095756fac66e8d1bdd16c5b683430597ffead421dd6a0fc0637f380bfc"
  license "MIT"

  bottle do
    root_url "https://github.com/php-io-extensions/homebrew-tap/releases/download/avkit-0.12.0"
    sha256 cellar: :any_skip_relocation, arm64_tahoe:   "42fc665a50e9a8893175f44911140ea309adec7d1dfbb069daba74996a193af7"
    sha256 cellar: :any_skip_relocation, arm64_sequoia: "e16cf5a90b79d94fb73a0dc9144d3e6d05060dce9996b0aac951a085668fcc43"
  end

  php_extension "avkit", series: "8.6", php: "shivammathur/php/php@8.6-zts", zts: true,
                priority: 30, configure: ["--enable-avkit"], requires: []
end
