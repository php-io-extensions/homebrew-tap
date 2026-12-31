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
  url "https://github.com/php-io-extensions/vulkan/archive/3b05e41d2c74bd03180e97911e4210142de7f8b1.tar.gz"
  version "0.12.1"
  sha256 "b728f7e96ccc050cf859e55f4dcdd011cca66970239b338491dcf8d84674c7d7"
  license "MIT"

  bottle do
    root_url "https://github.com/php-io-extensions/homebrew-tap/releases/download/vulkan-0.12.1"
    sha256 arm64_sequoia: "2c087fbcd6e4d94373287b1fb2960108d50679e69a43ce2b582e67157e25d453"
  end

  php_extension "vulkan", series: "8.6", php: "shivammathur/php/php@8.6-zts", zts: true,
                priority: 30, configure: ["--enable-vulkan"], requires: []

  depends_on "vulkan-headers" => :build

  depends_on "vulkan-loader"
  depends_on "molten-vk"
end
