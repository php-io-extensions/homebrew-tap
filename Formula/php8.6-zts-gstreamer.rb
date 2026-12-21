# typed: false
# frozen_string_literal: true

# Written by extensions/formula.rb from php-io-extensions/gstreamer. Not edited by hand.
# The tap's copy, beside this file. Homebrew also loads the copy of this file kept with the installed
# formula, which has none beside it: that one takes the published tap's.
abstract = File.expand_path("../Abstract/php-io-extension.rb", __dir__)
require File.exist?(abstract) ? abstract : Tap.fetch("php-io-extensions/tap").path.join("Abstract/php-io-extension").to_s

class Php86ZtsGstreamer < PhpIoExtension
  desc "1:1 PHP bindings of GStreamer 1.24: gstreamer, gstreamer-app, gstreamer-video, gstreamer-audio and gstreamer-pbutils, for PHP 8.6, thread safe (ZTS)"
  homepage "https://github.com/php-io-extensions/gstreamer"
  url "https://github.com/php-io-extensions/gstreamer/archive/e390f38d5f06cdbb7154dce2fbbcf7571d07c128.tar.gz"
  version "0.12.0"
  sha256 "b09b6f1284d5bb7e453e03ee6e2161fc826d2716b9b091a17ba981146b0e1d9b"
  license "MIT"

  bottle do
    root_url "https://github.com/php-io-extensions/homebrew-tap/releases/download/gstreamer-0.12.0"
    sha256 cellar: :any, arm64_tahoe:   "cf46fccfbc0f8d88dd5ba9cb478456c4b287829a7648ac233889ee0c9dd9b35b"
    sha256 cellar: :any, arm64_sequoia: "1d6ca744edbedec1bd95120df208b48010f0d2a4f797c9133dac2910cccf25f6"
  end

  php_extension "gstreamer", series: "8.6", php: "shivammathur/php/php@8.6-zts", zts: true,
                priority: 30, configure: ["--enable-gstreamer"], requires: []

  depends_on "gettext"
  depends_on "glib"
  depends_on "gstreamer"
end
