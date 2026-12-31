# typed: false
# frozen_string_literal: true

# Written by extensions/formula.rb from php-io-extensions/box3d. Not edited by hand.
# The tap's copy, beside this file. Homebrew also loads the copy of this file kept with the installed
# formula, which has none beside it: that one takes the published tap's.
abstract = File.expand_path("../Abstract/php-io-extension.rb", __dir__)
require File.exist?(abstract) ? abstract : Tap.fetch("php-io-extensions/tap").path.join("Abstract/php-io-extension").to_s

class Php85ZtsBox3d < PhpIoExtension
  desc "1:1 PHP bindings of Box3D main (0.2.0), with the library compiled into the extension, for PHP 8.5, thread safe (ZTS)"
  homepage "https://github.com/php-io-extensions/box3d"
  url "https://github.com/php-io-extensions/box3d/archive/7b6b966eb008d75c229561eb681e6ef06e591843.tar.gz"
  version "0.12.1"
  sha256 "8b6c15fbdf90143d5997bc7fe5a6b92acec380ee08193e5eb185a05bbb9a996d"
  license "MIT"

  bottle do
    root_url "https://github.com/php-io-extensions/homebrew-tap/releases/download/box3d-0.12.1"
    sha256 cellar: :any_skip_relocation, arm64_sequoia: "55ce53861eb0582cf8b5e326d9c6ec974cef07da1ca493aea22228ea8ca1eddf"
  end

  php_extension "box3d", series: "8.5", php: "shivammathur/php/php@8.5-zts", zts: true,
                priority: 30, configure: ["--enable-box3d"], requires: []
end
