# typed: false
# frozen_string_literal: true

# Written by extensions/formula.rb from php-io-extensions/open-gl. Not edited by hand.
# The tap's copy, beside this file. Homebrew also loads the copy of this file kept with the installed
# formula, which has none beside it: that one takes the published tap's.
abstract = File.expand_path("../Abstract/php-io-extension.rb", __dir__)
require File.exist?(abstract) ? abstract : Tap.fetch("php-io-extensions/tap").path.join("Abstract/php-io-extension").to_s

class Php85Opengl < PhpIoExtension
  desc "1:1 PHP bindings of the OpenGL 4.1 core / OpenGL ES 3 calls both dialects share, with CGL on macOS and EGL on Linux, for PHP 8.5"
  homepage "https://github.com/php-io-extensions/open-gl"
  url "https://github.com/php-io-extensions/open-gl/archive/04df8e1b4393b0ae74bfcbd01c83e751eadcf9ed.tar.gz"
  version "0.12.0"
  sha256 "5911b90f62c943c0b49d8f69407805bf485478c5514a28d9c77e8c0f2df47dda"
  license "MIT"

  bottle do
    root_url "https://github.com/php-io-extensions/homebrew-tap/releases/download/open-gl-0.12.0"
    sha256 cellar: :any_skip_relocation, arm64_tahoe:   "bdfdd481a10d10e390fa651ae878fb9febb27b0e6ae27c566a4f81193acf333b"
    sha256 cellar: :any_skip_relocation, arm64_sequoia: "eea120ec9cfe772903734da7dfc458042b9dacb20ffa2909fd815f991a165d79"
  end

  php_extension "opengl", series: "8.5", php: "php@8.5", zts: false,
                priority: 30, configure: ["--enable-opengl"], requires: []
end
