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
  url "https://github.com/php-io-extensions/metal/archive/addfda2d6d162e7997cbd2be90385d219b939386.tar.gz"
  version "0.12.2"
  sha256 "6f74b5ba4e8a3f045d00815fa309ead782ab303f808d1c7112570de588bae6a6"
  license "MIT"

  bottle do
    root_url "https://github.com/php-io-extensions/homebrew-tap/releases/download/metal-0.12.2"
    sha256 cellar: :any_skip_relocation, arm64_golden_gate: "8eec9a703d7365f856ffaf8c226065ad928b0b6d86b8d06457e95c14c48befbf"
    sha256 cellar: :any_skip_relocation, arm64_tahoe:       "f754dc0ab957670923fdcd8aab16bdc4db63d905669787ebb935c5cbb3de115f"
    sha256 cellar: :any_skip_relocation, arm64_sequoia:     "90b0db01339a3f02901fa08673fcf5d25c4b480dc830e57fbf183b7086e4f3dd"
  end

  php_extension "metal", series: "8.5", php: "shivammathur/php/php@8.5-zts", zts: true,
                priority: 30, configure: ["--enable-metal"], requires: []
end
