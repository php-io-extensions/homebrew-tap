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
  url "https://github.com/php-io-extensions/metal/archive/addfda2d6d162e7997cbd2be90385d219b939386.tar.gz"
  version "0.12.2"
  sha256 "6f74b5ba4e8a3f045d00815fa309ead782ab303f808d1c7112570de588bae6a6"
  license "MIT"

  bottle do
    root_url "https://github.com/php-io-extensions/homebrew-tap/releases/download/metal-0.12.2"
    sha256 cellar: :any_skip_relocation, arm64_golden_gate: "3ff290e751c86db96026865974d53d682d99fe2243c1fca36f3ac81fc4224009"
    sha256 cellar: :any_skip_relocation, arm64_tahoe:       "1b5633eb4c66c2d8c908199951e38503a087fb349417ea78969ce8a7f32848fe"
    sha256 cellar: :any_skip_relocation, arm64_sequoia:     "e941d552b069044562703564db2c58b5969711e963e07860d8d687236ec0b845"
  end

  php_extension "metal", series: "8.4", php: "shivammathur/php/php@8.4-zts", zts: true,
                priority: 30, configure: ["--enable-metal"], requires: []
end
