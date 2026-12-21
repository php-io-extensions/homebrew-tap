# typed: false
# frozen_string_literal: true

# Written by extensions/formula.rb from php-io-extensions/gstreamer. Not edited by hand.
# The tap's copy, beside this file. Homebrew also loads the copy of this file kept with the installed
# formula, which has none beside it: that one takes the published tap's.
abstract = File.expand_path("../Abstract/php-io-extension.rb", __dir__)
require File.exist?(abstract) ? abstract : Tap.fetch("php-io-extensions/tap").path.join("Abstract/php-io-extension").to_s

class Php84ZtsGstreamer < PhpIoExtension
  desc "1:1 PHP bindings of GStreamer 1.24: gstreamer, gstreamer-app, gstreamer-video, gstreamer-audio and gstreamer-pbutils, for PHP 8.4, thread safe (ZTS)"
  homepage "https://github.com/php-io-extensions/gstreamer"
  url "https://github.com/php-io-extensions/gstreamer/archive/e390f38d5f06cdbb7154dce2fbbcf7571d07c128.tar.gz"
  version "0.12.0"
  sha256 "b09b6f1284d5bb7e453e03ee6e2161fc826d2716b9b091a17ba981146b0e1d9b"
  license "MIT"

  bottle do
    root_url "https://github.com/php-io-extensions/homebrew-tap/releases/download/gstreamer-0.12.0"
    sha256 cellar: :any, arm64_tahoe:   "2fc61e15e2921d664dbade119bccfdd1c408a27b2d923d5e99b7bf14e623f9c1"
    sha256 cellar: :any, arm64_sequoia: "cc5f377030113aa5e290766927a4a32fb1845a85129810cd8f624244f9397645"
  end

  php_extension "gstreamer", series: "8.4", php: "shivammathur/php/php@8.4-zts", zts: true,
                priority: 30, configure: ["--enable-gstreamer"], requires: []

  depends_on "gettext"
  depends_on "glib"
  depends_on "gstreamer"
end
