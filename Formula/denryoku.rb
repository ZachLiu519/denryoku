class Denryoku < Formula
  desc "Granular CPU power tiers for Apple Silicon Macs via AppleCLPC"
  homepage "https://github.com/ZachLiu519/denryoku"
  # Pin a source snapshot until the first release is tagged.
  url "https://github.com/ZachLiu519/denryoku/archive/24daf7d3e8f54270a4b4f3e4615c107adda348f3.tar.gz"
  version "0.1.0"
  sha256 "07d565393d5c79002df2972f6e3b6ed0786b8a6d6b57c3d64502e2de33a0c639"
  license "MIT"
  head "https://github.com/ZachLiu519/denryoku.git", branch: "main"

  depends_on arch: :arm64
  depends_on macos: :sonoma

  def install
    system "swift", "build", *std_swift_args, "--product", "denryoku"
    bin.install ".build/release/denryoku"
  end

  test do
    assert_match "denryoku", shell_output("#{bin}/denryoku --help")
    # Read-only; should run on any Apple Silicon Mac without root.
    system bin/"denryoku", "tiers"
  end
end
