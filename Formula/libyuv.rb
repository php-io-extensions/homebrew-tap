class Libyuv < Formula
  desc "YUV conversion and scaling library"
  homepage "https://chromium.googlesource.com/libyuv/libyuv/"
  url "https://chromium.googlesource.com/libyuv/libyuv.git",
      revision: "f3dfcf65a7f2a966ebb06a21a3aca97cb795d45d"
  version "1993"
  license "BSD-3-Clause"

  bottle do
    root_url "https://github.com/php-io-extensions/homebrew-tap/releases/download/libyuv-1993"
    sha256 cellar: :any, arm64_tahoe:   "9d495c4a44c14857689be9b97ebb16673329552b93a245bddc95a1445a6d11de"
    sha256 cellar: :any, arm64_sequoia: "b2137c0f574412769df797995ac3e9537c13eee2e0a7d7fb05bc13cfde82ce33"
  end

  depends_on "cmake" => :build
  depends_on "jpeg-turbo"

  def install
    system "cmake", "-S", ".", "-B", "build", *std_cmake_args,
                    "-DCMAKE_INSTALL_NAME_DIR=#{opt_lib}",
                    "-DLIBYUV_DISABLE_JPEG=OFF", "-DUNIT_TEST=OFF"
    system "cmake", "--build", "build"
    system "cmake", "--install", "build"
  end

  test do
    (testpath/"test.c").write <<~C
      #include <libyuv.h>
      int main(void) { return InitCpuFlags() == 0; }
    C
    system ENV.cc, "test.c", "-I#{include}", "-L#{lib}", "-lyuv", "-o", "test"
    system "./test"
  end
end
