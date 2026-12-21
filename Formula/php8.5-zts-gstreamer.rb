# typed: false
# frozen_string_literal: true

# Written by extensions/formula.rb from php-io-extensions/gstreamer. Not edited by hand.
# The tap's copy, beside this file. Homebrew also loads the copy of this file kept with the installed
# formula, which has none beside it: that one takes the published tap's.
abstract = File.expand_path("../Abstract/php-io-extension.rb", __dir__)
require File.exist?(abstract) ? abstract : Tap.fetch("php-io-extensions/tap").path.join("Abstract/php-io-extension").to_s

class Php85ZtsGstreamer < PhpIoExtension
  desc "1:1 PHP bindings of GStreamer 1.24: gstreamer, gstreamer-app, gstreamer-video, gstreamer-audio and gstreamer-pbutils, for PHP 8.5, thread safe (ZTS)"
  homepage "https://github.com/php-io-extensions/gstreamer"
  url "https://github.com/php-io-extensions/gstreamer/archive/e390f38d5f06cdbb7154dce2fbbcf7571d07c128.tar.gz"
  version "0.12.0"
  sha256 "b09b6f1284d5bb7e453e03ee6e2161fc826d2716b9b091a17ba981146b0e1d9b"
  license "MIT"

  bottle do
    root_url "https://github.com/php-io-extensions/homebrew-tap/releases/download/gstreamer-0.12.0"
    sha256 cellar: :any, arm64_tahoe:   "3e8b9ac20ca186a7bf4b4a89dfa403161660f3e738dba02813ccb791966c3bba"
    sha256 cellar: :any, arm64_sequoia: "c62d84875639de09e162a141ecf6b8ac6a4c62eee53a64d2be51ad65082e023b"
  end

  php_extension "gstreamer", series: "8.5", php: "shivammathur/php/php@8.5-zts", zts: true,
                priority: 30, configure: ["--enable-gstreamer"], requires: []

  depends_on "gettext"
  depends_on "glib"
  depends_on "gstreamer"
end
