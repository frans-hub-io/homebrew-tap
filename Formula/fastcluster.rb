class Fastcluster < Formula
  desc "Command-line program for FastCluster virtual Kubernetes clusters"
  homepage "https://fastcluster.franshub.io"
  version "0.1.1"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/frans-hub-io/fastcluster/releases/download/v0.1.1/fastcluster_0.1.1_darwin_arm64.tar.gz"
      sha256 "4309300f08d6f27c461267ab934871d21c9fba4a211e6baa06dd5bf78cc5632a"
    end
    on_intel do
      url "https://github.com/frans-hub-io/fastcluster/releases/download/v0.1.1/fastcluster_0.1.1_darwin_amd64.tar.gz"
      sha256 "b16e4add93a0e93f5884705ad50a32b1c9f90f7d2cabdab259091cc3446ec636"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/frans-hub-io/fastcluster/releases/download/v0.1.1/fastcluster_0.1.1_linux_arm64.tar.gz"
      sha256 "8b34515160fa0d2d9dcb944f4ff1948b35d6e7d2c3b7b23ea6dd2a3aba01ebeb"
    end
    on_intel do
      url "https://github.com/frans-hub-io/fastcluster/releases/download/v0.1.1/fastcluster_0.1.1_linux_amd64.tar.gz"
      sha256 "19beb35230a521239b41da4f85c6518d4ea95ee3399783f52eec7448cf680246"
    end
  end

  def install
    bin.install "fastcluster"
    doc.install "THIRD-PARTY-NOTICES.txt"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/fastcluster --version")
  end
end
