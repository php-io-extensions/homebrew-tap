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
  url "https://github.com/php-io-extensions/metal/archive/addfda2d6d162e7997cbd2be90385d219b939386.tar.gz"
  version "0.12.2"
  sha256 "6f74b5ba4e8a3f045d00815fa309ead782ab303f808d1c7112570de588bae6a6"
  license "MIT"

  bottle do
    root_url "https://github.com/php-io-extensions/homebrew-tap/releases/download/metal-0.12.2"
    sha256 cellar: :any_skip_relocation, arm64_golden_gate: "1a5d450cc69b4fb004a5cb950e01e8040dfb1ea74a20fbd0520d423120d066b7"
    sha256 cellar: :any_skip_relocation, arm64_tahoe:       "e1b195088159b6c6e127d51a4a7643329aa85625bf68c17eeac8c6810b309eca"
    sha256 cellar: :any_skip_relocation, arm64_sequoia:     "39b791e9b9159b24c06279112715e66f0353c8fc5a070afa83877761f5d72d8f"
  end

  php_extension "metal", series: "8.6", php: "shivammathur/php/php@8.6-zts", zts: true,
                priority: 30, configure: ["--enable-metal"], requires: []
end
