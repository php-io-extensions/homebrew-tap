# typed: false
# frozen_string_literal: true

# Written by extensions/formula.rb from php-io-extensions/appkit. Not edited by hand.
# The tap's copy, beside this file. Homebrew also loads the copy of this file kept with the installed
# formula, which has none beside it: that one takes the published tap's.
abstract = File.expand_path("../Abstract/php-io-extension.rb", __dir__)
require File.exist?(abstract) ? abstract : Tap.fetch("php-io-extensions/tap").path.join("Abstract/php-io-extension").to_s

class Php84Appkit < PhpIoExtension
  desc "1:1 PHP bindings of AppKit and the CoreFoundation run loop it runs on, as classes named after their native counterparts, for PHP 8.4"
  homepage "https://github.com/php-io-extensions/appkit"
  url "https://github.com/php-io-extensions/appkit/archive/4987b6370f0bdf5a3dccfa488eacff1509e4e64c.tar.gz"
  version "0.12.6"
  sha256 "dee9f4c90257316038ac79c86c328c6c26a7ec7c1a512089554afe15d2815d5e"
  license "MIT"

  bottle do
    root_url "https://github.com/php-io-extensions/homebrew-tap/releases/download/appkit-0.12.6"
    sha256 cellar: :any_skip_relocation, arm64_golden_gate: "07a27a0b1e283d50f9d5dbf1b75cf7b3d342a6f9d7e24e9d4626df6f499c575a"
    sha256 cellar: :any_skip_relocation, arm64_tahoe:       "2dc3e06a995101296af0c13b4a5e9f4126d4e648ac808332481d56a5c5c99f8f"
    sha256 cellar: :any_skip_relocation, arm64_sequoia:     "ed87afad510dfbd9e19010822cd17dc87d30130da04b15d2ccc3b0974e7f7348"
  end

  php_extension "appkit", series: "8.4", php: "php@8.4", zts: false,
                priority: 30, configure: ["--enable-appkit"], requires: []
end
