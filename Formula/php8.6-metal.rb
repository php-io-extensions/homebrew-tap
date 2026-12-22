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
  url "https://github.com/php-io-extensions/metal/archive/e1a4b0a32ed13dfda4103ad179f7098e1b9c2967.tar.gz"
  version "0.12.1"
  sha256 "e1b2e4b3bd7ec1063d5ade67bf7fbf80144849ed697da85048ba4cd26c2c1a6f"
  license "MIT"

  bottle do
    root_url "https://github.com/php-io-extensions/homebrew-tap/releases/download/metal-0.12.1"
    sha256 cellar: :any_skip_relocation, arm64_tahoe:   "d638a201d7b3ee6f77b5b6cca23c15935f781eb9278696a6a2a2ea29be291905"
    sha256 cellar: :any_skip_relocation, arm64_sequoia: "f53a1c0b3bee291971a40ab8bec042fb8d9a9d4987c89e8a7df4db4e2b42ce51"
  end

  php_extension "metal", series: "8.6", php: "php", zts: false,
                priority: 30, configure: ["--enable-metal"], requires: []
end
