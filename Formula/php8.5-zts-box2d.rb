# typed: false
# frozen_string_literal: true

# Written by extensions/formula.rb from php-io-extensions/box2d. Not edited by hand.
# The tap's copy, beside this file. Homebrew also loads the copy of this file kept with the installed
# formula, which has none beside it: that one takes the published tap's.
abstract = File.expand_path("../Abstract/php-io-extension.rb", __dir__)
require File.exist?(abstract) ? abstract : Tap.fetch("php-io-extensions/tap").path.join("Abstract/php-io-extension").to_s

class Php85ZtsBox2d < PhpIoExtension
  desc "1:1 PHP bindings of Box2D 3.3.0, with the library compiled into the extension, for PHP 8.5, thread safe (ZTS)"
  homepage "https://github.com/php-io-extensions/box2d"
  url "https://github.com/php-io-extensions/box2d/archive/e5131d359385e733c97852ea216778e216519f7f.tar.gz"
  version "0.12.0"
  sha256 "f5a5b03b144f6dac2d089a2c9caec502b610dc701969402f15a40e95259104c3"
  license "MIT"

  bottle do
    root_url "https://github.com/php-io-extensions/homebrew-tap/releases/download/box2d-0.12.0"
    sha256 cellar: :any_skip_relocation, arm64_tahoe:   "e82c8199bc3baf5367216558f02ee1c795161be3e372ae3201f0eca3e5de60d2"
    sha256 cellar: :any_skip_relocation, arm64_sequoia: "7e6d4710de63145a4657c956ae13a7587ffb304a463cd1eec673c61dcc282edd"
  end

  php_extension "box2d", series: "8.5", php: "shivammathur/php/php@8.5-zts", zts: true,
                priority: 30, configure: ["--enable-box2d"], requires: []
end
