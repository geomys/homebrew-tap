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
      url "https://github.com/geomys/goup/releases/download/v1.1.0/goup-v1.1.0-darwin-arm64.tar.gz"
      sha256 "59be4da5c2b50fad80ef0d54758c8e40dc806e97e43616601fb808ec25d561e3"
    end
    on_intel do
      url "https://github.com/geomys/goup/releases/download/v1.1.0/goup-v1.1.0-darwin-amd64.tar.gz"
      sha256 "8f058feb66b77f9a957e466587b3f217506518548d787546a7ddfce215ae6001"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/geomys/goup/releases/download/v1.1.0/goup-v1.1.0-linux-arm64.tar.gz"
      sha256 "2ffc8ea910692344d281eb25e3e2f327ed59809ae809514a054eb84e3554ca5e"
    end
    on_intel do
      url "https://github.com/geomys/goup/releases/download/v1.1.0/goup-v1.1.0-linux-amd64.tar.gz"
      sha256 "b96925d8b76740ad5482c3c68730323c42107d7b74ee64f9ae65ae2316d5c4e6"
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
