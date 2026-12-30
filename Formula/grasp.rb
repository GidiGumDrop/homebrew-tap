class Grasp < Formula
  desc "Find repository conventions and enforce them as tested rules for coding agents and CI"
  homepage "https://github.com/GidiGumDrop/grasp"
  version "0.9.0"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/GidiGumDrop/grasp/releases/download/v0.9.0/grasp-v0.9.0-aarch64-apple-darwin.tar.gz"
      sha256 "1f0e0bb8ae45feebe444385c00d09df35722b76569d7d3c29248a60882958acf"
    end
    on_intel do
      url "https://github.com/GidiGumDrop/grasp/releases/download/v0.9.0/grasp-v0.9.0-x86_64-apple-darwin.tar.gz"
      sha256 "8eb136dccdc2821d318e1f9166fd28c427d576608b5280396c276d38fee54dc2"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/GidiGumDrop/grasp/releases/download/v0.9.0/grasp-v0.9.0-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "72b7b5b18e1d97355b80622960200b24dffbe9e04d0db88c3d20bf2f9fc0d0eb"
    end
    on_intel do
      url "https://github.com/GidiGumDrop/grasp/releases/download/v0.9.0/grasp-v0.9.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "b3641364a5ab820977f80f926b1f5dd8056fb34e1168c46fcb604adb2317f7dd"
    end
  end

  def install
    bin.install "grasp"
  end

  test do
    assert_match "grasp #{version}", shell_output("#{bin}/grasp --version")
  end
end
