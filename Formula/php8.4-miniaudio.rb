# typed: false
# frozen_string_literal: true

# Written by extensions/formula.rb from php-io-extensions/miniaudio. Not edited by hand.
# The tap's copy, beside this file. Homebrew also loads the copy of this file kept with the installed
# formula, which has none beside it: that one takes the published tap's.
abstract = File.expand_path("../Abstract/php-io-extension.rb", __dir__)
require File.exist?(abstract) ? abstract : Tap.fetch("php-io-extensions/tap").path.join("Abstract/php-io-extension").to_s

class Php84Miniaudio < PhpIoExtension
  desc "1:1 PHP bindings of miniaudio 0.11.26, with the library compiled into the extension, for PHP 8.4"
  homepage "https://github.com/php-io-extensions/miniaudio"
  url "https://github.com/php-io-extensions/miniaudio/archive/41678e050067544c2ec9c0b91f281dd3f425a1ce.tar.gz"
  version "0.12.0"
  sha256 "e20fc313254679bab883e81e1e84d70529cd283dddd1b099bdb72e8fab77d9b8"
  license "MIT"

  bottle do
    root_url "https://github.com/php-io-extensions/homebrew-tap/releases/download/miniaudio-0.12.0"
    sha256 cellar: :any_skip_relocation, arm64_tahoe:   "64dd85d8111d2c5bee4e2ae46ddbbabf333152b45269950ccdc3b35c580c34a5"
    sha256 cellar: :any_skip_relocation, arm64_sequoia: "cfb7c4c1b204690c6787c7f2fe5f9469437ee0cbe2944294b27df50f501906a1"
  end

  php_extension "miniaudio", series: "8.4", php: "php@8.4", zts: false,
                priority: 30, configure: ["--enable-miniaudio"], requires: []
end
