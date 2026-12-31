# typed: false
# frozen_string_literal: true

# Written by extensions/formula.rb from php-io-extensions/appkit. Not edited by hand.
# The tap's copy, beside this file. Homebrew also loads the copy of this file kept with the installed
# formula, which has none beside it: that one takes the published tap's.
abstract = File.expand_path("../Abstract/php-io-extension.rb", __dir__)
require File.exist?(abstract) ? abstract : Tap.fetch("php-io-extensions/tap").path.join("Abstract/php-io-extension").to_s

class Php85Appkit < PhpIoExtension
  desc "1:1 PHP bindings of AppKit and the CoreFoundation run loop it runs on, as classes named after their native counterparts, for PHP 8.5"
  homepage "https://github.com/php-io-extensions/appkit"
  url "https://github.com/php-io-extensions/appkit/archive/4987b6370f0bdf5a3dccfa488eacff1509e4e64c.tar.gz"
  version "0.12.6"
  sha256 "dee9f4c90257316038ac79c86c328c6c26a7ec7c1a512089554afe15d2815d5e"
  license "MIT"

  bottle do
    root_url "https://github.com/php-io-extensions/homebrew-tap/releases/download/appkit-0.12.6"
    sha256 cellar: :any_skip_relocation, arm64_golden_gate: "78cdbe053be8d4b2b5976babcbb63a7c00881356a554820344e43f98b99b879e"
    sha256 cellar: :any_skip_relocation, arm64_tahoe:       "59daa3684d8e4c458c496e101732a5d82ae10332bbaecf10c230ca7a52773c9d"
    sha256 cellar: :any_skip_relocation, arm64_sequoia:     "c089981e48015bd1c0232e5df6a7b5cee1a024dc30dd353a3373373e014ed6c4"
  end

  php_extension "appkit", series: "8.5", php: "php@8.5", zts: false,
                priority: 30, configure: ["--enable-appkit"], requires: []
end
