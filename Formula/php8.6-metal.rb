# typed: false
# frozen_string_literal: true

# Written by extensions/formula.rb from php-io-extensions/metal. Not edited by hand.
# The tap's copy, beside this file. Homebrew also loads the copy of this file kept with the installed
# formula, which has none beside it: that one takes the published tap's.
abstract = File.expand_path("../Abstract/php-io-extension.rb", __dir__)
require File.exist?(abstract) ? abstract : Tap.fetch("php-io-extensions/tap").path.join("Abstract/php-io-extension").to_s

class Php86Metal < PhpIoExtension
  desc "1:1 PHP bindings of Metal and CAMetalLayer, as classes named after their native counterparts, for PHP 8.6"
  homepage "https://github.com/php-io-extensions/metal"
  url "https://github.com/php-io-extensions/metal/archive/9a1ffb7beaad8bc7de13f18b847c16c7decce9d1.tar.gz"
  version "0.12.0"
  sha256 "5391a51a6fe64622db0bea0555d3a29779cae5a1775456307f3062c2980be1b7"
  license "MIT"

  bottle do
    root_url "https://github.com/php-io-extensions/homebrew-tap/releases/download/metal-0.12.0"
    sha256 cellar: :any_skip_relocation, arm64_tahoe:   "632b878d6c5545d1bca0e158f26caef5ac01924207e9960934ffa942e6599496"
    sha256 cellar: :any_skip_relocation, arm64_sequoia: "7944959225f6471b9e783421c957826263408e11672c5e985f1ebab4dd2ec546"
  end

  php_extension "metal", series: "8.6", php: "php", zts: false,
                priority: 30, configure: ["--enable-metal"], requires: []
end
