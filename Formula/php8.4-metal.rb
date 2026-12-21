# typed: false
# frozen_string_literal: true

# Written by extensions/formula.rb from php-io-extensions/metal. Not edited by hand.
# The tap's copy, beside this file. Homebrew also loads the copy of this file kept with the installed
# formula, which has none beside it: that one takes the published tap's.
abstract = File.expand_path("../Abstract/php-io-extension.rb", __dir__)
require File.exist?(abstract) ? abstract : Tap.fetch("php-io-extensions/tap").path.join("Abstract/php-io-extension").to_s

class Php84Metal < PhpIoExtension
  desc "1:1 PHP bindings of Metal and CAMetalLayer, as classes named after their native counterparts, for PHP 8.4"
  homepage "https://github.com/php-io-extensions/metal"
  url "https://github.com/php-io-extensions/metal/archive/9a1ffb7beaad8bc7de13f18b847c16c7decce9d1.tar.gz"
  version "0.12.0"
  sha256 "5391a51a6fe64622db0bea0555d3a29779cae5a1775456307f3062c2980be1b7"
  license "MIT"

  bottle do
    root_url "https://github.com/php-io-extensions/homebrew-tap/releases/download/metal-0.12.0"
    sha256 cellar: :any_skip_relocation, arm64_tahoe:   "03fb8ebdbfb0e87d5725e6fe3795275ccc10c29b74952256bd214d26e4a46e61"
    sha256 cellar: :any_skip_relocation, arm64_sequoia: "5721b540943689738503fe568a9d954cf2477a23e19da95df98c8e27d408340f"
  end

  php_extension "metal", series: "8.4", php: "php@8.4", zts: false,
                priority: 30, configure: ["--enable-metal"], requires: []
end
