# typed: false
# frozen_string_literal: true

# Written by extensions/formula.rb from php-io-extensions/appkit. Not edited by hand.
# The tap's copy, beside this file. Homebrew also loads the copy of this file kept with the installed
# formula, which has none beside it: that one takes the published tap's.
abstract = File.expand_path("../Abstract/php-io-extension.rb", __dir__)
require File.exist?(abstract) ? abstract : Tap.fetch("php-io-extensions/tap").path.join("Abstract/php-io-extension").to_s

class Php86Appkit < PhpIoExtension
  desc "1:1 PHP bindings of AppKit and the CoreFoundation run loop it runs on, as classes named after their native counterparts, for PHP 8.6"
  homepage "https://github.com/php-io-extensions/appkit"
  url "https://github.com/php-io-extensions/appkit/archive/4987b6370f0bdf5a3dccfa488eacff1509e4e64c.tar.gz"
  version "0.12.6"
  sha256 "dee9f4c90257316038ac79c86c328c6c26a7ec7c1a512089554afe15d2815d5e"
  license "MIT"

  bottle do
    root_url "https://github.com/php-io-extensions/homebrew-tap/releases/download/appkit-0.12.6"
    sha256 cellar: :any_skip_relocation, arm64_golden_gate: "ee0745c85e82494e122eb2025e2d4fb2003465f656695234e216d5936b0c0061"
    sha256 cellar: :any_skip_relocation, arm64_tahoe:       "d61b1357e6f220b83602755fd3d6e996b3b42e56021b47b32c9d6ab957440ea3"
    sha256 cellar: :any_skip_relocation, arm64_sequoia:     "6037e284feeb88e2b1a067cb39fb420cfe070f577ccc94842273023d4f9128bc"
  end

  php_extension "appkit", series: "8.6", php: "php", zts: false,
                priority: 30, configure: ["--enable-appkit"], requires: []
end
