class Libyuv < Formula
  desc "YUV conversion and scaling library"
  homepage "https://chromium.googlesource.com/libyuv/libyuv/"
  url "https://chromium.googlesource.com/libyuv/libyuv.git",
      revision: "f3dfcf65a7f2a966ebb06a21a3aca97cb795d45d"
  version "1993"
  license "BSD-3-Clause"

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
