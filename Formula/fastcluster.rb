class Fastcluster < Formula
  desc "Command-line program for FastCluster virtual Kubernetes clusters"
  homepage "https://fastcluster.franshub.io"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/frans-hub-io/fastcluster/releases/download/v0.1.2/fastcluster_0.1.2_darwin_arm64.tar.gz"
      sha256 "81f81d0deaf533135638a1013f3ce19ed1b6452cd5f118661481c16fa6299909"
    end
    on_intel do
      url "https://github.com/frans-hub-io/fastcluster/releases/download/v0.1.2/fastcluster_0.1.2_darwin_amd64.tar.gz"
      sha256 "e0a30ba03de12e93cb58e6a4e9798229a2f18e43258940c5a8567e7dfc4b867a"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/frans-hub-io/fastcluster/releases/download/v0.1.2/fastcluster_0.1.2_linux_arm64.tar.gz"
      sha256 "dd0ff61aebddf626132ce49b76ceea8f928cb6b40509fb418670711d1440807a"
    end
    on_intel do
      url "https://github.com/frans-hub-io/fastcluster/releases/download/v0.1.2/fastcluster_0.1.2_linux_amd64.tar.gz"
      sha256 "ba6b89005b919b47a32fec08c55927aa0d685db8eb4fbf367183f2d303939a69"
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
