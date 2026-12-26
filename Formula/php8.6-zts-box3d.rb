# typed: false
# frozen_string_literal: true

# Written by extensions/formula.rb from php-io-extensions/box3d. Not edited by hand.
# The tap's copy, beside this file. Homebrew also loads the copy of this file kept with the installed
# formula, which has none beside it: that one takes the published tap's.
abstract = File.expand_path("../Abstract/php-io-extension.rb", __dir__)
require File.exist?(abstract) ? abstract : Tap.fetch("php-io-extensions/tap").path.join("Abstract/php-io-extension").to_s

class Php86ZtsBox3d < PhpIoExtension
  desc "1:1 PHP bindings of Box3D main (0.2.0), with the library compiled into the extension, for PHP 8.6, thread safe (ZTS)"
  homepage "https://github.com/php-io-extensions/box3d"
  url "https://github.com/php-io-extensions/box3d/archive/419e9a585e95b130775ea345e5af06039a340818.tar.gz"
  version "0.12.0"
  sha256 "8a7368b628e599aeb2f02c706644ab0bb6986188fc4818e1531ed8f870fe48a6"
  license "MIT"

  bottle do
    root_url "https://github.com/php-io-extensions/homebrew-tap/releases/download/box3d-0.12.0"
    sha256 cellar: :any_skip_relocation, arm64_sequoia: "ddc31d493d3f65e09a28f1d49919c9ac9f67d5c7f738eb683bb62c508bf265f1"
  end

  php_extension "box3d", series: "8.6", php: "shivammathur/php/php@8.6-zts", zts: true,
                priority: 30, configure: ["--enable-box3d"], requires: []
end
