# typed: false
# frozen_string_literal: true

# Written by extensions/formula.rb from php-io-extensions/metal. Not edited by hand.
# The tap's copy, beside this file. Homebrew also loads the copy of this file kept with the installed
# formula, which has none beside it: that one takes the published tap's.
abstract = File.expand_path("../Abstract/php-io-extension.rb", __dir__)
require File.exist?(abstract) ? abstract : Tap.fetch("php-io-extensions/tap").path.join("Abstract/php-io-extension").to_s

class Php85Metal < PhpIoExtension
  desc "1:1 PHP bindings of Metal and CAMetalLayer, as classes named after their native counterparts, for PHP 8.5"
  homepage "https://github.com/php-io-extensions/metal"
  url "https://github.com/php-io-extensions/metal/archive/addfda2d6d162e7997cbd2be90385d219b939386.tar.gz"
  version "0.12.2"
  sha256 "6f74b5ba4e8a3f045d00815fa309ead782ab303f808d1c7112570de588bae6a6"
  license "MIT"

  bottle do
    root_url "https://github.com/php-io-extensions/homebrew-tap/releases/download/metal-0.12.2"
    sha256 cellar: :any_skip_relocation, arm64_golden_gate: "019f0d04dfedb21fa04fdbd4039d9a1e61a44499e62c4031d0a4a339ef0839d8"
    sha256 cellar: :any_skip_relocation, arm64_tahoe:       "b67abb84de89219f3dfbb03c179ce8e255c945416b6bfb99004396e969f081f8"
    sha256 cellar: :any_skip_relocation, arm64_sequoia:     "698ada63eeffa61e071b9504a704c605e0d7449ab953e2aed1361ef3062e070c"
  end

  php_extension "metal", series: "8.5", php: "php@8.5", zts: false,
                priority: 30, configure: ["--enable-metal"], requires: []
end
