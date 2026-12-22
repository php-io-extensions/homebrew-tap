# typed: false
# frozen_string_literal: true

# Written by extensions/formula.rb from php-io-extensions/metal. Not edited by hand.
# The tap's copy, beside this file. Homebrew also loads the copy of this file kept with the installed
# formula, which has none beside it: that one takes the published tap's.
abstract = File.expand_path("../Abstract/php-io-extension.rb", __dir__)
require File.exist?(abstract) ? abstract : Tap.fetch("php-io-extensions/tap").path.join("Abstract/php-io-extension").to_s

class Php85ZtsMetal < PhpIoExtension
  desc "1:1 PHP bindings of Metal and CAMetalLayer, as classes named after their native counterparts, for PHP 8.5, thread safe (ZTS)"
  homepage "https://github.com/php-io-extensions/metal"
  url "https://github.com/php-io-extensions/metal/archive/e1a4b0a32ed13dfda4103ad179f7098e1b9c2967.tar.gz"
  version "0.12.1"
  sha256 "e1b2e4b3bd7ec1063d5ade67bf7fbf80144849ed697da85048ba4cd26c2c1a6f"
  license "MIT"

  bottle do
    root_url "https://github.com/php-io-extensions/homebrew-tap/releases/download/metal-0.12.1"
    sha256 cellar: :any_skip_relocation, arm64_tahoe:   "fb6606bf7d13cb9355051f6550b0f6350deddcdf350f347b8cb17c8f3766b149"
    sha256 cellar: :any_skip_relocation, arm64_sequoia: "d9a1665f061a0b280e792df29820cede374c74f5ebf0b8ca25b3428d4854e6c3"
  end

  php_extension "metal", series: "8.5", php: "shivammathur/php/php@8.5-zts", zts: true,
                priority: 30, configure: ["--enable-metal"], requires: []
end
