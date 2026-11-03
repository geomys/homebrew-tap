class Goup < Formula
  desc "Go command that selects, downloads, and runs Go toolchains"
  homepage "https://github.com/geomys/goup"
  license "BSD-3-Clause"

  livecheck do
    url :stable
    strategy :github_latest
  end

  on_macos do
    on_arm do
      url "https://github.com/geomys/goup/releases/download/v1.0.0/goup-v1.0.0-darwin-arm64.tar.gz"
      sha256 "6010c59d1ccda72fbe51e56bc9b788773c1c9a404e592b25bd9f32c248ec6fa8"
    end
    on_intel do
      url "https://github.com/geomys/goup/releases/download/v1.0.0/goup-v1.0.0-darwin-amd64.tar.gz"
      sha256 "cb13eb36690ae3e5f33be79267dfdf88c4a548644e277536bac9751827bc3a61"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/geomys/goup/releases/download/v1.0.0/goup-v1.0.0-linux-arm64.tar.gz"
      sha256 "8eea9b91b5b8b91e8eb3ce6aff7f0adad3211ec5475cc4555f76518e44af2779"
    end
    on_intel do
      url "https://github.com/geomys/goup/releases/download/v1.0.0/goup-v1.0.0-linux-amd64.tar.gz"
      sha256 "ee14b9767f9f100b93637086049f273c286128c8033c66945336ddaee15c3ecb"
    end
  end

  conflicts_with "go", because: "both install a `go` binary"

  def install
    bin.install "go"
  end

  test do
    # Homebrew sets GOTOOLCHAIN=local, which goup rejects, and GOENV=off.
    ENV["GOTOOLCHAIN"] = "local"
    assert_match "GOTOOLCHAIN=local is not supported", shell_output("#{bin}/go version 2>&1", 1)
    ENV.delete "GOTOOLCHAIN"
    ENV["GOENV"] = testpath/"go.env"
    system bin/"go", "env", "-w", "GOTOOLCHAIN=go1.27.3+auto"
    assert_match "GOTOOLCHAIN=go1.27.3+auto", (testpath/"go.env").read
    assert_equal "go1.27.3+auto", shell_output("#{bin}/go env GOTOOLCHAIN").chomp
  end
end
