class Grasp < Formula
  desc "Find repository conventions and enforce them as tested rules for coding agents and CI"
  homepage "https://github.com/GidiGumDrop/grasp"
  version "0.8.1"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/GidiGumDrop/grasp/releases/download/v0.8.1/grasp-v0.8.1-aarch64-apple-darwin.tar.gz"
      sha256 "d3babb9d5d863fa64d2a45df6bea6906663d12a5e72e35f6175970141d997f70"
    end
    on_intel do
      url "https://github.com/GidiGumDrop/grasp/releases/download/v0.8.1/grasp-v0.8.1-x86_64-apple-darwin.tar.gz"
      sha256 "b506acf6b45dd86e6e4e315e2f62543a41a52b976483b6589b4344a3b73d0189"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/GidiGumDrop/grasp/releases/download/v0.8.1/grasp-v0.8.1-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "c1760ed56f01ffe17928960cba5e6a34c5e065d4da3dc6b44cb902b6461f7913"
    end
    on_intel do
      url "https://github.com/GidiGumDrop/grasp/releases/download/v0.8.1/grasp-v0.8.1-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "1b9222d9e98392502b4a41cef04eaf5b8089efd24abee01b4eb0cbaf4c3d2283"
    end
  end

  def install
    bin.install "grasp"
  end

  test do
    assert_match "grasp #{version}", shell_output("#{bin}/grasp --version")
  end
end
