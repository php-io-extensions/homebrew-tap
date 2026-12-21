# typed: false
# frozen_string_literal: true

# Written by extensions/formula.rb from php-io-extensions/box2d. Not edited by hand.
# The tap's copy, beside this file. Homebrew also loads the copy of this file kept with the installed
# formula, which has none beside it: that one takes the published tap's.
abstract = File.expand_path("../Abstract/php-io-extension.rb", __dir__)
require File.exist?(abstract) ? abstract : Tap.fetch("php-io-extensions/tap").path.join("Abstract/php-io-extension").to_s

class Php85Box2d < PhpIoExtension
  desc "1:1 PHP bindings of Box2D 3.3.0, with the library compiled into the extension, for PHP 8.5"
  homepage "https://github.com/php-io-extensions/box2d"
  url "https://github.com/php-io-extensions/box2d/archive/e5131d359385e733c97852ea216778e216519f7f.tar.gz"
  version "0.12.0"
  sha256 "f5a5b03b144f6dac2d089a2c9caec502b610dc701969402f15a40e95259104c3"
  license "MIT"

  bottle do
    root_url "https://github.com/php-io-extensions/homebrew-tap/releases/download/box2d-0.12.0"
    sha256 cellar: :any_skip_relocation, arm64_tahoe:   "2f8cd97b6c0a4400855181e9277ea69c66dbd50d847b87b445c906922738beb1"
    sha256 cellar: :any_skip_relocation, arm64_sequoia: "0d95e42844b2f8bb4d7c8cfd5d6796b931c05d41829134e4f839f96cec3d1244"
  end

  php_extension "box2d", series: "8.5", php: "php@8.5", zts: false,
                priority: 30, configure: ["--enable-box2d"], requires: []
end
