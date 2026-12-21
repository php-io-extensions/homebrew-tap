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
  url "https://github.com/php-io-extensions/metal/archive/9a1ffb7beaad8bc7de13f18b847c16c7decce9d1.tar.gz"
  version "0.12.0"
  sha256 "5391a51a6fe64622db0bea0555d3a29779cae5a1775456307f3062c2980be1b7"
  license "MIT"

  bottle do
    root_url "https://github.com/php-io-extensions/homebrew-tap/releases/download/metal-0.12.0"
    sha256 cellar: :any_skip_relocation, arm64_tahoe:   "a70bbc87bf8812a2b11fc65050501539e14beae14111af9168770e30b31ea43b"
    sha256 cellar: :any_skip_relocation, arm64_sequoia: "e387066d888d158d8155c6d07d7f68e5248b7a000d9818872d9bf2dbf2c61a1f"
  end

  php_extension "metal", series: "8.4", php: "shivammathur/php/php@8.4-zts", zts: true,
                priority: 30, configure: ["--enable-metal"], requires: []
end
