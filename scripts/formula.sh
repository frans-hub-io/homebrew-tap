#!/usr/bin/env bash
# usage: formula.sh VERSION SHA256SUMS   prints the formula of a FastCluster release
set -euo pipefail
version=$1 sums=$2

fail()
{
  echo "$1" >&2
  exit 1
}

sha()
{
  local s
  s=$(awk -v f="fastcluster_${version}_$1.tar.gz" '$2 == f || $2 == "*" f { print $1 }' "${sums}")
  if [[ ! "${s}" =~ ^[0-9a-f]{64}$ ]]; then fail "no checksum for $1"; fi
  echo "${s}"
}

if [[ ! "${version}" =~ ^[0-9]+\.[0-9]+\.[0-9]+$ ]]; then fail "not a release version: ${version}"; fi
darwin_arm=$(sha darwin_arm64)
darwin_intel=$(sha darwin_amd64)
linux_arm=$(sha linux_arm64)
linux_intel=$(sha linux_amd64)
base="https://github.com/frans-hub-io/fastcluster/releases/download/v${version}/fastcluster_${version}"
cat <<EOF
class Fastcluster < Formula
  desc "Command-line program for FastCluster virtual Kubernetes clusters"
  homepage "https://fastcluster.franshub.io"
  version "${version}"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "${base}_darwin_arm64.tar.gz"
      sha256 "${darwin_arm}"
    end
    on_intel do
      url "${base}_darwin_amd64.tar.gz"
      sha256 "${darwin_intel}"
    end
  end

  on_linux do
    on_arm do
      url "${base}_linux_arm64.tar.gz"
      sha256 "${linux_arm}"
    end
    on_intel do
      url "${base}_linux_amd64.tar.gz"
      sha256 "${linux_intel}"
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
EOF
