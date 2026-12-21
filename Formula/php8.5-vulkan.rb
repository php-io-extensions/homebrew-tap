# typed: false
# frozen_string_literal: true

# Written by extensions/formula.rb from php-io-extensions/vulkan. Not edited by hand.
# The tap's copy, beside this file. Homebrew also loads the copy of this file kept with the installed
# formula, which has none beside it: that one takes the published tap's.
abstract = File.expand_path("../Abstract/php-io-extension.rb", __dir__)
require File.exist?(abstract) ? abstract : Tap.fetch("php-io-extensions/tap").path.join("Abstract/php-io-extension").to_s

class Php85Vulkan < PhpIoExtension
  desc "1:1 PHP bindings of Vulkan: devices, memory, pipelines, commands, swapchains and the Linux dmabuf export, for PHP 8.5"
  homepage "https://github.com/php-io-extensions/vulkan"
  url "https://github.com/php-io-extensions/vulkan/archive/c49aa4e8d1c23f67f7f59af3f1c043ee3712bf54.tar.gz"
  version "0.12.0"
  sha256 "0d1a3f2d86592f580c13f4927f1460048e77bf5191020ea719f7f1ad69b2cdb0"
  license "MIT"

  bottle do
    root_url "https://github.com/php-io-extensions/homebrew-tap/releases/download/vulkan-0.12.0"
    sha256 cellar: :any, arm64_tahoe:   "69b2e981c6204dcf024c932825c497ecc08ed90d3507d038b66ad57ebce20088"
    sha256 cellar: :any, arm64_sequoia: "ee59a7a388b94207ead192dc0bee3bf4c8ba130a45be8365cfb02b18e9dc7d33"
  end

  php_extension "vulkan", series: "8.5", php: "php@8.5", zts: false,
                priority: 30, configure: ["--enable-vulkan"], requires: []

  depends_on "vulkan-headers" => :build

  depends_on "vulkan-loader"
  depends_on "molten-vk"
end
