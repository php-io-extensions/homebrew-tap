# typed: false
# frozen_string_literal: true

# Written by extensions/formula.rb from php-io-extensions/miniaudio. Not edited by hand.
# The tap's copy, beside this file. Homebrew also loads the copy of this file kept with the installed
# formula, which has none beside it: that one takes the published tap's.
abstract = File.expand_path("../Abstract/php-io-extension.rb", __dir__)
require File.exist?(abstract) ? abstract : Tap.fetch("php-io-extensions/tap").path.join("Abstract/php-io-extension").to_s

class Php84ZtsMiniaudio < PhpIoExtension
  desc "1:1 PHP bindings of miniaudio 0.11.26, with the library compiled into the extension, for PHP 8.4, thread safe (ZTS)"
  homepage "https://github.com/php-io-extensions/miniaudio"
  url "https://github.com/php-io-extensions/miniaudio/archive/41678e050067544c2ec9c0b91f281dd3f425a1ce.tar.gz"
  version "0.12.0"
  sha256 "e20fc313254679bab883e81e1e84d70529cd283dddd1b099bdb72e8fab77d9b8"
  license "MIT"

  bottle do
    root_url "https://github.com/php-io-extensions/homebrew-tap/releases/download/miniaudio-0.12.0"
    sha256 cellar: :any_skip_relocation, arm64_tahoe:   "02288673a4695e7ff97c3ea5a439df79d88c425d42070b34a790523eaf3ef25d"
    sha256 cellar: :any_skip_relocation, arm64_sequoia: "2570f862aa03eec43f736aa00f29a759fb7e862e53d41551d636c4874dfaf696"
  end

  php_extension "miniaudio", series: "8.4", php: "shivammathur/php/php@8.4-zts", zts: true,
                priority: 30, configure: ["--enable-miniaudio"], requires: []
end
