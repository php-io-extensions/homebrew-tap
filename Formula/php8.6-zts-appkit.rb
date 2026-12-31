# typed: false
# frozen_string_literal: true

# Written by extensions/formula.rb from php-io-extensions/appkit. Not edited by hand.
# The tap's copy, beside this file. Homebrew also loads the copy of this file kept with the installed
# formula, which has none beside it: that one takes the published tap's.
abstract = File.expand_path("../Abstract/php-io-extension.rb", __dir__)
require File.exist?(abstract) ? abstract : Tap.fetch("php-io-extensions/tap").path.join("Abstract/php-io-extension").to_s

class Php86ZtsAppkit < PhpIoExtension
  desc "1:1 PHP bindings of AppKit and the CoreFoundation run loop it runs on, as classes named after their native counterparts, for PHP 8.6, thread safe (ZTS)"
  homepage "https://github.com/php-io-extensions/appkit"
  url "https://github.com/php-io-extensions/appkit/archive/4987b6370f0bdf5a3dccfa488eacff1509e4e64c.tar.gz"
  version "0.12.6"
  sha256 "dee9f4c90257316038ac79c86c328c6c26a7ec7c1a512089554afe15d2815d5e"
  license "MIT"

  bottle do
    root_url "https://github.com/php-io-extensions/homebrew-tap/releases/download/appkit-0.12.6"
    sha256 cellar: :any_skip_relocation, arm64_golden_gate: "423f0d6f6c97d0a3a127061aeaecef28e6480a8ff514eb7b79c5bcff164b7375"
    sha256 cellar: :any_skip_relocation, arm64_tahoe:       "7d34526c13a1c192a2aee581a030a27f5dead1cfc34ee3f4653fc4d9e0166151"
    sha256 cellar: :any_skip_relocation, arm64_sequoia:     "e11fa7828651913edb35b43d2b0eb9cab5ee8f9d193c8209cc6b93168f98d176"
  end

  php_extension "appkit", series: "8.6", php: "shivammathur/php/php@8.6-zts", zts: true,
                priority: 30, configure: ["--enable-appkit"], requires: []
end
