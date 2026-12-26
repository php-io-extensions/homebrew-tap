# typed: false
# frozen_string_literal: true

# Written by extensions/formula.rb from php-io-extensions/avkit. Not edited by hand.
# The tap's copy, beside this file. Homebrew also loads the copy of this file kept with the installed
# formula, which has none beside it: that one takes the published tap's.
abstract = File.expand_path("../Abstract/php-io-extension.rb", __dir__)
require File.exist?(abstract) ? abstract : Tap.fetch("php-io-extensions/tap").path.join("Abstract/php-io-extension").to_s

class Php86Avkit < PhpIoExtension
  desc "1:1 PHP bindings of AVFoundation, AVFAudio, AVKit, CoreMedia and CoreVideo, as classes and functions named after their native counterparts, for PHP 8.6"
  homepage "https://github.com/php-io-extensions/avkit"
  url "https://github.com/php-io-extensions/avkit/archive/66e74a785796fb79e5f9b42b8bede5e34bd141bd.tar.gz"
  version "0.12.2"
  sha256 "4c19817cbbb2443b71dc0541e7d88d0f84a8b75d577cdb794932db94f877bd18"
  license "MIT"

  bottle do
    root_url "https://github.com/php-io-extensions/homebrew-tap/releases/download/avkit-0.12.2"
    sha256 cellar: :any_skip_relocation, arm64_golden_gate: "cd3d5f80897c940f36d0253faf0d63201f33c2a747cbae10f56d947685e2cb9a"
    sha256 cellar: :any_skip_relocation, arm64_tahoe:       "a88aa991ce172811e380e54ed427ce275ed6aae31b5f30956ededddcb0092e87"
    sha256 cellar: :any_skip_relocation, arm64_sequoia:     "4b9497ad4360bf19754171998f0d09cbf24d2a0e380b2dd3863ab4bc56055e35"
  end

  php_extension "avkit", series: "8.6", php: "php", zts: false,
                priority: 30, configure: ["--enable-avkit"], requires: []
end
