# typed: false
# frozen_string_literal: true

# Written by extensions/formula.rb from php-io-extensions/metal. Not edited by hand.
# The tap's copy, beside this file. Homebrew also loads the copy of this file kept with the installed
# formula, which has none beside it: that one takes the published tap's.
abstract = File.expand_path("../Abstract/php-io-extension.rb", __dir__)
require File.exist?(abstract) ? abstract : Tap.fetch("php-io-extensions/tap").path.join("Abstract/php-io-extension").to_s

class Php84ZtsMetal < PhpIoExtension
  desc "1:1 PHP bindings of Metal and CAMetalLayer, as classes named after their native counterparts, for PHP 8.4, thread safe (ZTS)"
  homepage "https://github.com/php-io-extensions/metal"
  url "https://github.com/php-io-extensions/metal/archive/e1a4b0a32ed13dfda4103ad179f7098e1b9c2967.tar.gz"
  version "0.12.1"
  sha256 "e1b2e4b3bd7ec1063d5ade67bf7fbf80144849ed697da85048ba4cd26c2c1a6f"
  license "MIT"

  bottle do
    root_url "https://github.com/php-io-extensions/homebrew-tap/releases/download/metal-0.12.1"
    sha256 cellar: :any_skip_relocation, arm64_tahoe:   "1e4228f20ccf24c8e8630d47edad37e8b55f0a832222e443ca0c9a3bc859cb2a"
    sha256 cellar: :any_skip_relocation, arm64_sequoia: "3a34210ab5903ba38b6b2c49428ee78707eb79f5f3f8a1913ecc3ef61d103ddd"
  end

  php_extension "metal", series: "8.4", php: "shivammathur/php/php@8.4-zts", zts: true,
                priority: 30, configure: ["--enable-metal"], requires: []
end
