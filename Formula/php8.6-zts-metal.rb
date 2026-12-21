# typed: false
# frozen_string_literal: true

# Written by extensions/formula.rb from php-io-extensions/metal. Not edited by hand.
# The tap's copy, beside this file. Homebrew also loads the copy of this file kept with the installed
# formula, which has none beside it: that one takes the published tap's.
abstract = File.expand_path("../Abstract/php-io-extension.rb", __dir__)
require File.exist?(abstract) ? abstract : Tap.fetch("php-io-extensions/tap").path.join("Abstract/php-io-extension").to_s

class Php86ZtsMetal < PhpIoExtension
  desc "1:1 PHP bindings of Metal and CAMetalLayer, as classes named after their native counterparts, for PHP 8.6, thread safe (ZTS)"
  homepage "https://github.com/php-io-extensions/metal"
  url "https://github.com/php-io-extensions/metal/archive/9a1ffb7beaad8bc7de13f18b847c16c7decce9d1.tar.gz"
  version "0.12.0"
  sha256 "5391a51a6fe64622db0bea0555d3a29779cae5a1775456307f3062c2980be1b7"
  license "MIT"

  bottle do
    root_url "https://github.com/php-io-extensions/homebrew-tap/releases/download/metal-0.12.0"
    sha256 cellar: :any_skip_relocation, arm64_tahoe:   "29b2e8a5cd9b92a3ea87f827dc121912d3c025eb252f9f6c7a0137e184aade3d"
    sha256 cellar: :any_skip_relocation, arm64_sequoia: "32ffb9599045e6749cc775e4ff97feb655793cd7df5f36f53f607810374e3f68"
  end

  php_extension "metal", series: "8.6", php: "shivammathur/php/php@8.6-zts", zts: true,
                priority: 30, configure: ["--enable-metal"], requires: []
end
