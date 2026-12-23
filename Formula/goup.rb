class Goup < Formula
  desc "Go command that selects, downloads, and runs Go toolchains"
  homepage "https://github.com/geomys/goup"
  license "BSD-3-Clause"
  revision 1

  livecheck do
    url :stable
    strategy :github_latest
  end

  on_macos do
    on_arm do
      url "https://github.com/geomys/goup/releases/download/v1.2.0/goup-v1.2.0-darwin-arm64.tar.gz"
      sha256 "49cf9eb958f80b6f206c00355e63fe9d8761184f5e0be0b314a0193837fabf5d"
    end
    on_intel do
      url "https://github.com/geomys/goup/releases/download/v1.2.0/goup-v1.2.0-darwin-amd64.tar.gz"
      sha256 "3bd78abb34db8e4fab0e08c6818bbe4beceeb9ce91e60150d469b76b3f3065b1"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/geomys/goup/releases/download/v1.2.0/goup-v1.2.0-linux-arm64.tar.gz"
      sha256 "701633673a0d78843462b91ff4dd4966226d6f7a6e029576387d4c83633246d1"
    end
    on_intel do
      url "https://github.com/geomys/goup/releases/download/v1.2.0/goup-v1.2.0-linux-amd64.tar.gz"
      sha256 "cbc3db9169b30792298ad7e185d44c51c1c30ea996c31aba21f2eeebec3dd53b"
    end
  end

  conflicts_with "go", because: "both install a `go` binary"

  def install
    bin.install "go"
    # Run the gofmt of the default toolchain. Like in a regular Go install, its
    # version doesn't depend on the go.mod in the current directory.
    (bin/"gofmt").write <<~SH
      #!/bin/sh
      goroot=$(GOTOOLCHAIN=local "#{bin}/go" env GOROOT) || exit
      exec "$goroot/bin/gofmt" "$@"
    SH
  end

  test do
    # Homebrew deletes the test directory, including the module cache.
    ENV["GOFLAGS"] = "-modcacherw"
    (testpath/"go.mod").write "module m\ngo 1.999\n"
    assert_equal "package p\n", pipe_output("#{bin}/gofmt", "package  p\n", 0)
    rm "go.mod"

    assert_match(/^go1\./, shell_output("#{bin}/go env GOUPTOOLCHAIN"))
    # Homebrew sets GOENV=off.
    ENV["GOENV"] = testpath/"go.env"
    system bin/"go", "env", "-w", "GOUPTOOLCHAIN=go1.27.6"
    assert_match "GOUPTOOLCHAIN=go1.27.6", (testpath/"go.env").read
    assert_equal "go1.27.6", shell_output("#{bin}/go env GOUPTOOLCHAIN").chomp
  end
end
