# typed: false
# frozen_string_literal: true

# Written by extensions/formula.rb from php-io-extensions/yuv. Not edited by hand.
# The tap's copy, beside this file. Homebrew also loads the copy of this file kept with the installed
# formula, which has none beside it: that one takes the published tap's.
abstract = File.expand_path("../Abstract/php-io-extension.rb", __dir__)
require File.exist?(abstract) ? abstract : Tap.fetch("php-io-extensions/tap").path.join("Abstract/php-io-extension").to_s

class Php85ZtsYuv < PhpIoExtension
  desc "1:1 PHP bindings of libyuv. Plane pointers are integer addresses., for PHP 8.5, thread safe (ZTS)"
  homepage "https://github.com/php-io-extensions/yuv"
  url "https://github.com/php-io-extensions/yuv/archive/3fe06e8047e4e99f852385d977974f989d5a4975.tar.gz"
  version "0.12.0"
  sha256 "bd1f6bfe6bbed2dc2202b2440fcdaf4ef26e751ea67159f7c9ed7ca21e86db2b"
  license "MIT"

  bottle do
    root_url "https://github.com/php-io-extensions/homebrew-tap/releases/download/yuv-0.12.0"
    sha256 cellar: :any, arm64_tahoe:   "719beaaaa1b5bdce8cbdbaf6b73b04079c9eddb42e9b07e4e49f464af491c231"
    sha256 cellar: :any, arm64_sequoia: "fce26e9cc4e53c8b3e87164113a1c20db2c5b1ef7efcc747c38422eb73c8ce91"
  end

  php_extension "yuv", series: "8.5", php: "shivammathur/php/php@8.5-zts", zts: true,
                priority: 30, configure: ["--with-yuv"], requires: []

  depends_on "libyuv"
end
