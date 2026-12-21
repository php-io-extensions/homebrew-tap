# typed: false
# frozen_string_literal: true

# Written by extensions/formula.rb from php-io-extensions/vulkan. Not edited by hand.
# The tap's copy, beside this file. Homebrew also loads the copy of this file kept with the installed
# formula, which has none beside it: that one takes the published tap's.
abstract = File.expand_path("../Abstract/php-io-extension.rb", __dir__)
require File.exist?(abstract) ? abstract : Tap.fetch("php-io-extensions/tap").path.join("Abstract/php-io-extension").to_s

class Php86ZtsVulkan < PhpIoExtension
  desc "1:1 PHP bindings of Vulkan: devices, memory, pipelines, commands, swapchains and the Linux dmabuf export, for PHP 8.6, thread safe (ZTS)"
  homepage "https://github.com/php-io-extensions/vulkan"
  url "https://github.com/php-io-extensions/vulkan/archive/c49aa4e8d1c23f67f7f59af3f1c043ee3712bf54.tar.gz"
  version "0.12.0"
  sha256 "0d1a3f2d86592f580c13f4927f1460048e77bf5191020ea719f7f1ad69b2cdb0"
  license "MIT"

  bottle do
    root_url "https://github.com/php-io-extensions/homebrew-tap/releases/download/vulkan-0.12.0"
    sha256 cellar: :any, arm64_tahoe:   "4ea565cfaff6558b4e5bd443fe84351d617691f74f62d21d2a65a3d85976639a"
    sha256 cellar: :any, arm64_sequoia: "3a2a27568d8bc18185f4e00cce79730eaca6bce8a4135851ea4ee20c200d5c2a"
  end

  php_extension "vulkan", series: "8.6", php: "shivammathur/php/php@8.6-zts", zts: true,
                priority: 30, configure: ["--enable-vulkan"], requires: []

  depends_on "vulkan-headers" => :build

  depends_on "vulkan-loader"
  depends_on "molten-vk"
end
