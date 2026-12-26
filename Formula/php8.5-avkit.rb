# typed: false
# frozen_string_literal: true

# Written by extensions/formula.rb from php-io-extensions/avkit. Not edited by hand.
# The tap's copy, beside this file. Homebrew also loads the copy of this file kept with the installed
# formula, which has none beside it: that one takes the published tap's.
abstract = File.expand_path("../Abstract/php-io-extension.rb", __dir__)
require File.exist?(abstract) ? abstract : Tap.fetch("php-io-extensions/tap").path.join("Abstract/php-io-extension").to_s

class Php85Avkit < PhpIoExtension
  desc "1:1 PHP bindings of AVFoundation, AVFAudio, AVKit, CoreMedia and CoreVideo, as classes and functions named after their native counterparts, for PHP 8.5"
  homepage "https://github.com/php-io-extensions/avkit"
  url "https://github.com/php-io-extensions/avkit/archive/66e74a785796fb79e5f9b42b8bede5e34bd141bd.tar.gz"
  version "0.12.2"
  sha256 "4c19817cbbb2443b71dc0541e7d88d0f84a8b75d577cdb794932db94f877bd18"
  license "MIT"

  bottle do
    root_url "https://github.com/php-io-extensions/homebrew-tap/releases/download/avkit-0.12.2"
    sha256 cellar: :any_skip_relocation, arm64_golden_gate: "c50c3e9d9f92df2d0e3449dffeba562279e82e24fb21753d41410f36eb8ee8db"
    sha256 cellar: :any_skip_relocation, arm64_tahoe:       "c2e9c688b20dbc3e313a5d351b9a3d2b07e662b1dd20ebe78b14ffce2bdd0034"
    sha256 cellar: :any_skip_relocation, arm64_sequoia:     "39d27c5154c8ebb6d6b5868a0dc167250befe1c1d511321a926ad2173cf6406b"
  end

  php_extension "avkit", series: "8.5", php: "php@8.5", zts: false,
                priority: 30, configure: ["--enable-avkit"], requires: []
end
