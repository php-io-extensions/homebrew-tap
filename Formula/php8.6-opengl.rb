# typed: false
# frozen_string_literal: true

# Written by extensions/formula.rb from php-io-extensions/open-gl. Not edited by hand.
# The tap's copy, beside this file. Homebrew also loads the copy of this file kept with the installed
# formula, which has none beside it: that one takes the published tap's.
abstract = File.expand_path("../Abstract/php-io-extension.rb", __dir__)
require File.exist?(abstract) ? abstract : Tap.fetch("php-io-extensions/tap").path.join("Abstract/php-io-extension").to_s

class Php86Opengl < PhpIoExtension
  desc "1:1 PHP bindings of the OpenGL 4.1 core / OpenGL ES 3 calls both dialects share, with CGL on macOS and EGL on Linux, for PHP 8.6"
  homepage "https://github.com/php-io-extensions/open-gl"
  url "https://github.com/php-io-extensions/open-gl/archive/04df8e1b4393b0ae74bfcbd01c83e751eadcf9ed.tar.gz"
  version "0.12.0"
  sha256 "5911b90f62c943c0b49d8f69407805bf485478c5514a28d9c77e8c0f2df47dda"
  license "MIT"

  bottle do
    root_url "https://github.com/php-io-extensions/homebrew-tap/releases/download/open-gl-0.12.0"
    sha256 cellar: :any_skip_relocation, arm64_tahoe:   "c7715db768c80f00e9eb2c51e3df53fc7e3ccc4a697bc733a0795fd8a459080c"
    sha256 cellar: :any_skip_relocation, arm64_sequoia: "331777a26cc6b8f800cb15ac77f22bcfa24d54d009bc3e5e3746340d9b8ddb8b"
  end

  php_extension "opengl", series: "8.6", php: "php", zts: false,
                priority: 30, configure: ["--enable-opengl"], requires: []
end
