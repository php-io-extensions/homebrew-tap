# typed: false
# frozen_string_literal: true

# Written by extensions/formula.rb from php-io-extensions/gstreamer. Not edited by hand.
# The tap's copy, beside this file. Homebrew also loads the copy of this file kept with the installed
# formula, which has none beside it: that one takes the published tap's.
abstract = File.expand_path("../Abstract/php-io-extension.rb", __dir__)
require File.exist?(abstract) ? abstract : Tap.fetch("php-io-extensions/tap").path.join("Abstract/php-io-extension").to_s

class Php84Gstreamer < PhpIoExtension
  desc "1:1 PHP bindings of GStreamer 1.24: gstreamer, gstreamer-app, gstreamer-video, gstreamer-audio and gstreamer-pbutils, for PHP 8.4"
  homepage "https://github.com/php-io-extensions/gstreamer"
  url "https://github.com/php-io-extensions/gstreamer/archive/e390f38d5f06cdbb7154dce2fbbcf7571d07c128.tar.gz"
  version "0.12.0"
  sha256 "b09b6f1284d5bb7e453e03ee6e2161fc826d2716b9b091a17ba981146b0e1d9b"
  license "MIT"

  bottle do
    root_url "https://github.com/php-io-extensions/homebrew-tap/releases/download/gstreamer-0.12.0"
    sha256 cellar: :any, arm64_tahoe:   "e48f121994a382c24615219524aa7c03af1043beee33849c47f153e7e056b13c"
    sha256 cellar: :any, arm64_sequoia: "47c55e5b2a736d7955b79157e9a65be7d8dcac0a9e9dd57637c9bc38f08ff791"
  end

  php_extension "gstreamer", series: "8.4", php: "php@8.4", zts: false,
                priority: 30, configure: ["--enable-gstreamer"], requires: []

  depends_on "gettext"
  depends_on "glib"
  depends_on "gstreamer"
end
