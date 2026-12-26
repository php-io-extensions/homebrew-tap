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
  url "https://github.com/php-io-extensions/avkit/archive/66e74a785796fb79e5f9b42b8bede5e34bd141bd.tar.gz"
  version "0.12.2"
  sha256 "4c19817cbbb2443b71dc0541e7d88d0f84a8b75d577cdb794932db94f877bd18"
  license "MIT"

  bottle do
    root_url "https://github.com/php-io-extensions/homebrew-tap/releases/download/avkit-0.12.2"
    sha256 cellar: :any_skip_relocation, arm64_golden_gate: "30ed903b56bbd10f468eb4237a21bdc6ff795581b6601b81010cb30940387b18"
    sha256 cellar: :any_skip_relocation, arm64_tahoe:       "5d3f9cedaa4105ab04abbca7313fb523f8c07f86ffbc780995818d3b774d5700"
    sha256 cellar: :any_skip_relocation, arm64_sequoia:     "800d54af255327927356fac453afa3892f2d187b6937ac8d9f1e7c0cea722cd1"
  end

  php_extension "avkit", series: "8.4", php: "shivammathur/php/php@8.4-zts", zts: true,
                priority: 30, configure: ["--enable-avkit"], requires: []
end
