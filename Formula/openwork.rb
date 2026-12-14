class Openwork < Formula
  desc "Cross-platform .ow app runner"
  homepage "https://github.com/ciao22king/OpenWork"
  url "https://github.com/ciao22king/OpenWork/archive/refs/tags/v0.1.0.tar.gz"
  # TODO: replace with the real sha256 once tag v0.1.0 is pushed
  sha256 "0000000000000000000000000000000000000000000000000000000000000000"
  license "Apache-2.0"

  depends_on "rust" => :build
  depends_on "go" => :build

  def install
    system "cargo", "build", "--release", "-p", "openwork-runner"
    bin.install "target/release/ow" => "ow"
  end

  test do
    assert_match "OpenWork", shell_output("#{bin}/ow --version")
  end
end
