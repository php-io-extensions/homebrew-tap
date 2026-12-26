# typed: false
# frozen_string_literal: true

# Written by extensions/formula.rb from php-io-extensions/box3d. Not edited by hand.
# The tap's copy, beside this file. Homebrew also loads the copy of this file kept with the installed
# formula, which has none beside it: that one takes the published tap's.
abstract = File.expand_path("../Abstract/php-io-extension.rb", __dir__)
require File.exist?(abstract) ? abstract : Tap.fetch("php-io-extensions/tap").path.join("Abstract/php-io-extension").to_s

class Php84Box3d < PhpIoExtension
  desc "1:1 PHP bindings of Box3D main (0.2.0), with the library compiled into the extension, for PHP 8.4"
  homepage "https://github.com/php-io-extensions/box3d"
  url "https://github.com/php-io-extensions/box3d/archive/419e9a585e95b130775ea345e5af06039a340818.tar.gz"
  version "0.12.0"
  sha256 "8a7368b628e599aeb2f02c706644ab0bb6986188fc4818e1531ed8f870fe48a6"
  license "MIT"

  bottle do
    root_url "https://github.com/php-io-extensions/homebrew-tap/releases/download/box3d-0.12.0"
    sha256 cellar: :any_skip_relocation, arm64_sequoia: "af749f74f1f928fcd8cbb13551d59215a41397d2278690396ce9da03942a4dbb"
  end

  php_extension "box3d", series: "8.4", php: "php@8.4", zts: false,
                priority: 30, configure: ["--enable-box3d"], requires: []
end
