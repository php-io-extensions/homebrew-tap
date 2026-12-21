# typed: false
# frozen_string_literal: true

# Written by extensions/formula.rb from php-io-extensions/avkit. Not edited by hand.
# The tap's copy, beside this file. Homebrew also loads the copy of this file kept with the installed
# formula, which has none beside it: that one takes the published tap's.
abstract = File.expand_path("../Abstract/php-io-extension.rb", __dir__)
require File.exist?(abstract) ? abstract : Tap.fetch("php-io-extensions/tap").path.join("Abstract/php-io-extension").to_s

class Php84ZtsAvkit < PhpIoExtension
  desc "1:1 PHP bindings of AVFoundation, AVFAudio, AVKit, CoreMedia and CoreVideo, as classes and functions named after their native counterparts, for PHP 8.4, thread safe (ZTS)"
  homepage "https://github.com/php-io-extensions/avkit"
  url "https://github.com/php-io-extensions/avkit/archive/7c4be03cb613d15f3869942214e80229af2e7ab4.tar.gz"
  version "0.12.0"
  sha256 "100091095756fac66e8d1bdd16c5b683430597ffead421dd6a0fc0637f380bfc"
  license "MIT"

  bottle do
    root_url "https://github.com/php-io-extensions/homebrew-tap/releases/download/avkit-0.12.0"
    sha256 cellar: :any_skip_relocation, arm64_tahoe:   "66268aae9bf129a0947ed1f21fccc9f91db7326fa05c8b64908f50959941d3ba"
    sha256 cellar: :any_skip_relocation, arm64_sequoia: "03ee8ebf1dafe6f3ac66c2e119e71b75c955344d7ec3071c86a06393cf5da675"
  end

  php_extension "avkit", series: "8.4", php: "shivammathur/php/php@8.4-zts", zts: true,
                priority: 30, configure: ["--enable-avkit"], requires: []
end
