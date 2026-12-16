class Prism < Formula
  desc "High-performance zero-copy CLI/TUI file and archive inspector"
  homepage "https://github.com/bunter12/prism"
  url "https://github.com/bunter12/prism/archive/refs/tags/v1.0.1.tar.gz"
  sha256 "e15df5ec080f0de9e8ef471eb5d38db2ed2bb36290e7764e0f5a6328560dc630"
  license "MIT"

  depends_on "cmake" => :build
  uses_from_macos "zlib"

  def install
    system "cmake", "-S", ".", "-B", "build", *std_cmake_args
    system "cmake", "--build", "build"
    system "cmake", "--install", "build"
  end

  test do
    assert_match "prism version", shell_output("#{bin}/prism --version")
  end
end