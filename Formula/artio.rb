# Generated when a release of artio is published. Edits here are overwritten:
# change packaging/homebrew in https://github.com/ibrahimsn98/artio instead.
class Artio < Formula
  desc "Manage plugins, skills and MCP servers of your local coding agents"
  homepage "https://github.com/ibrahimsn98/artio"
  license "GPL-3.0-only"

  on_macos do
    on_arm do
      url "https://github.com/ibrahimsn98/artio/releases/download/v0.1.0/artio_0.1.0_darwin_arm64.tar.gz"
      sha256 "aa146a1b89792eb09597769254576a42aef6395a1c437e6ee7f211cfca32cbde"
    end
    on_intel do
      url "https://github.com/ibrahimsn98/artio/releases/download/v0.1.0/artio_0.1.0_darwin_amd64.tar.gz"
      sha256 "ffebd007962c19ff7e831c0dfca886b0cad86f468e9d17365e14e5e04dc86e36"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/ibrahimsn98/artio/releases/download/v0.1.0/artio_0.1.0_linux_arm64.tar.gz"
      sha256 "6fb52ef1405bcf9b30e115fdb14e5265c61eecbbdbaf27e529314cf7b28930c2"
    end
    on_intel do
      url "https://github.com/ibrahimsn98/artio/releases/download/v0.1.0/artio_0.1.0_linux_amd64.tar.gz"
      sha256 "83fd50952cfea015ff568e3753cf92687b60120409b80b1319d4a0814e767e43"
    end
  end

  def install
    bin.install "artio"
    generate_completions_from_executable(bin/"artio", "completion")
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/artio version")
  end
end
