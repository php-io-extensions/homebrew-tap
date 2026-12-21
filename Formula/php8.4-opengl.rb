# typed: false
# frozen_string_literal: true

# Written by extensions/formula.rb from php-io-extensions/open-gl. Not edited by hand.
# The tap's copy, beside this file. Homebrew also loads the copy of this file kept with the installed
# formula, which has none beside it: that one takes the published tap's.
abstract = File.expand_path("../Abstract/php-io-extension.rb", __dir__)
require File.exist?(abstract) ? abstract : Tap.fetch("php-io-extensions/tap").path.join("Abstract/php-io-extension").to_s

class Php84Opengl < PhpIoExtension
  desc "1:1 PHP bindings of the OpenGL 4.1 core / OpenGL ES 3 calls both dialects share, with CGL on macOS and EGL on Linux, for PHP 8.4"
  homepage "https://github.com/php-io-extensions/open-gl"
  url "https://github.com/php-io-extensions/open-gl/archive/04df8e1b4393b0ae74bfcbd01c83e751eadcf9ed.tar.gz"
  version "0.12.0"
  sha256 "5911b90f62c943c0b49d8f69407805bf485478c5514a28d9c77e8c0f2df47dda"
  license "MIT"

  bottle do
    root_url "https://github.com/php-io-extensions/homebrew-tap/releases/download/open-gl-0.12.0"
    sha256 cellar: :any_skip_relocation, arm64_tahoe:   "fa713380ace527635961015cfbd9b801154c98bfbc635e1146f17a119394f65e"
    sha256 cellar: :any_skip_relocation, arm64_sequoia: "8fd66f887cf7cdc2a062016e48465cb12902b21fdf86e76529b992de8e827208"
  end

  php_extension "opengl", series: "8.4", php: "php@8.4", zts: false,
                priority: 30, configure: ["--enable-opengl"], requires: []
end
