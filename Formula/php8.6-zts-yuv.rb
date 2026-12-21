# typed: false
# frozen_string_literal: true

# Written by extensions/formula.rb from php-io-extensions/yuv. Not edited by hand.
# The tap's copy, beside this file. Homebrew also loads the copy of this file kept with the installed
# formula, which has none beside it: that one takes the published tap's.
abstract = File.expand_path("../Abstract/php-io-extension.rb", __dir__)
require File.exist?(abstract) ? abstract : Tap.fetch("php-io-extensions/tap").path.join("Abstract/php-io-extension").to_s

class Php86ZtsYuv < PhpIoExtension
  desc "1:1 PHP bindings of libyuv. Plane pointers are integer addresses., for PHP 8.6, thread safe (ZTS)"
  homepage "https://github.com/php-io-extensions/yuv"
  url "https://github.com/php-io-extensions/yuv/archive/3fe06e8047e4e99f852385d977974f989d5a4975.tar.gz"
  version "0.12.0"
  sha256 "bd1f6bfe6bbed2dc2202b2440fcdaf4ef26e751ea67159f7c9ed7ca21e86db2b"
  license "MIT"

  bottle do
    root_url "https://github.com/php-io-extensions/homebrew-tap/releases/download/yuv-0.12.0"
    sha256 cellar: :any, arm64_tahoe:   "d7c5fb588b055848f19527fc73a7af42a519b41ea418763b9d909afcfc2a2548"
    sha256 cellar: :any, arm64_sequoia: "fbf9080ee6b6d1e8e028da21ad937c7fce27295c9bf5f69518bb878bcd026c7f"
  end

  php_extension "yuv", series: "8.6", php: "shivammathur/php/php@8.6-zts", zts: true,
                priority: 30, configure: ["--with-yuv"], requires: []

  depends_on "libyuv"
end
