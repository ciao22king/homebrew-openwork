class Openwork < Formula
  desc "Cross-platform .ow app runner"
  homepage "https://github.com/ciao22king/OpenWork"
  url "https://github.com/ciao22king/OpenWork/archive/refs/tags/v0.0.2.tar.gz"
  sha256 "b129624f0695271922ea7a5f696d342ef25d1fb30b706e27867a0e514c90438d"
  license "Apache-2.0"

  depends_on "go" => :build
  depends_on "rust" => :build

  def install
    system "cargo", "build", "--release", "-p", "openwork-runner"
    bin.install "target/release/ow" => "ow"
  end

  test do
    assert_match "ow 0.0.2", shell_output("#{bin}/ow --version")
  end
end
