# Generated when a release of artio is published. Edits here are overwritten:
# change packaging/homebrew in https://github.com/ibrahimsn98/artio instead.
class Artio < Formula
  desc "Manage plugins, skills and MCP servers of your local coding agents"
  homepage "https://github.com/ibrahimsn98/artio"
  license "GPL-3.0-only"

  on_macos do
    on_arm do
      url "https://github.com/ibrahimsn98/artio/releases/download/v0.2.0/artio_0.2.0_darwin_arm64.tar.gz"
      sha256 "6155fdd5aa1713425227f636ad8455949aa76d026c114a54dcbb22cca0893ec5"
    end
    on_intel do
      url "https://github.com/ibrahimsn98/artio/releases/download/v0.2.0/artio_0.2.0_darwin_amd64.tar.gz"
      sha256 "c13ddc801ec5476fc589146aec122ad8abd8d368accdfec7cd3b33eb96b01e4f"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/ibrahimsn98/artio/releases/download/v0.2.0/artio_0.2.0_linux_arm64.tar.gz"
      sha256 "8fbd1dcd3f75906077258e2ec35acfda22654b20708da6bc7e6b7376fb446220"
    end
    on_intel do
      url "https://github.com/ibrahimsn98/artio/releases/download/v0.2.0/artio_0.2.0_linux_amd64.tar.gz"
      sha256 "6dc829823a4d2deabf075b0dafe4e281fe585e184da2e667d2663c556133a2e9"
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
