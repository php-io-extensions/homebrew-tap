# typed: false
# frozen_string_literal: true

# Written by extensions/formula.rb from php-io-extensions/pixman. Not edited by hand.
# The tap's copy, beside this file. Homebrew also loads the copy of this file kept with the installed
# formula, which has none beside it: that one takes the published tap's.
abstract = File.expand_path("../Abstract/php-io-extension.rb", __dir__)
require File.exist?(abstract) ? abstract : Tap.fetch("php-io-extensions/tap").path.join("Abstract/php-io-extension").to_s

class Php84Pixman < PhpIoExtension
  desc "1:1 PHP bindings of the system's pixman (0.42.2 or newer), the pixel-manipulation library under cairo and the X server, for PHP 8.4"
  homepage "https://github.com/php-io-extensions/pixman"
  url "https://github.com/php-io-extensions/pixman/archive/6a0083ddc8d0525791f5ae6e17bb0d5566aed6b2.tar.gz"
  version "0.12.0"
  sha256 "3b39af68925141e9863bd72eaebb2dbffe5112d2a6ef6ee09f27f103135938f2"
  license "MIT"

  bottle do
    root_url "https://github.com/php-io-extensions/homebrew-tap/releases/download/pixman-0.12.0"
    sha256 cellar: :any, arm64_tahoe:   "4a7328138e93e5103b835ff1fd553e8ca1285c97e8633e6560e8719a43357566"
    sha256 cellar: :any, arm64_sequoia: "d3cd78c49676672aa07747eb4e5fbf0fd06adc8cf85fdf44241fa933cadedca7"
  end

  php_extension "pixman", series: "8.4", php: "php@8.4", zts: false,
                priority: 30, configure: ["--enable-pixman"], requires: []

  depends_on "pixman"
end
