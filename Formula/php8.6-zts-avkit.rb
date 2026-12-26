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
  url "https://github.com/php-io-extensions/avkit/archive/66e74a785796fb79e5f9b42b8bede5e34bd141bd.tar.gz"
  version "0.12.2"
  sha256 "4c19817cbbb2443b71dc0541e7d88d0f84a8b75d577cdb794932db94f877bd18"
  license "MIT"

  bottle do
    root_url "https://github.com/php-io-extensions/homebrew-tap/releases/download/avkit-0.12.2"
    sha256 cellar: :any_skip_relocation, arm64_golden_gate: "7f54f1f5eb100f07c61e7e5816ef271978bd1bf0b2d0d2e14163d6bff4b3700a"
    sha256 cellar: :any_skip_relocation, arm64_tahoe:       "04dc867880d89541c9374b56b4e4712cf56750cd919ae0ce56aea737b89659a6"
    sha256 cellar: :any_skip_relocation, arm64_sequoia:     "a387a9af34bf8a4484b7042dbcb8e06d38274f2238cc2a99f6b57b48a16413bc"
  end

  php_extension "avkit", series: "8.6", php: "shivammathur/php/php@8.6-zts", zts: true,
                priority: 30, configure: ["--enable-avkit"], requires: []
end
