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
  url "https://github.com/php-io-extensions/avkit/archive/66e74a785796fb79e5f9b42b8bede5e34bd141bd.tar.gz"
  version "0.12.2"
  sha256 "4c19817cbbb2443b71dc0541e7d88d0f84a8b75d577cdb794932db94f877bd18"
  license "MIT"

  bottle do
    root_url "https://github.com/php-io-extensions/homebrew-tap/releases/download/avkit-0.12.2"
    sha256 cellar: :any_skip_relocation, arm64_golden_gate: "87369346b10dec25ae59eeb97f38ad6da2d52e1dafcc6724d970de4a84fe85ac"
    sha256 cellar: :any_skip_relocation, arm64_tahoe:       "9d404f2aa11550867c0bfcf5f6705485ae0bfa1db590ecccf112c59aa2083186"
    sha256 cellar: :any_skip_relocation, arm64_sequoia:     "e851192d8063cc8aefe2f7c16dd2b0494855f52f8b0c7082152bd8521af68715"
  end

  php_extension "avkit", series: "8.4", php: "php@8.4", zts: false,
                priority: 30, configure: ["--enable-avkit"], requires: []
end
