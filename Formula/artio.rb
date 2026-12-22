# Generated when a release of artio is published. Edits here are overwritten:
# change packaging/homebrew in https://github.com/ibrahimsn98/artio instead.
class Artio < Formula
  desc "Manage plugins, skills and MCP servers of your local coding agents"
  homepage "https://github.com/ibrahimsn98/artio"
  license "GPL-3.0-only"

  on_macos do
    on_arm do
      url "https://github.com/ibrahimsn98/artio/releases/download/v0.4.1/artio_0.4.1_darwin_arm64.tar.gz"
      sha256 "079a9867274e24f93adc93908ac0ef3688941610a56572c4cf3ecbd836aa34e6"
    end
    on_intel do
      url "https://github.com/ibrahimsn98/artio/releases/download/v0.4.1/artio_0.4.1_darwin_amd64.tar.gz"
      sha256 "3d9466f464ba473398556a99eeb15355551b92437db0c32bbb5fd11c3879a7f1"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/ibrahimsn98/artio/releases/download/v0.4.1/artio_0.4.1_linux_arm64.tar.gz"
      sha256 "7d34a4465dacb4b5d93a407fd30f0344a054691a2b16ab8c5a4a661af416a476"
    end
    on_intel do
      url "https://github.com/ibrahimsn98/artio/releases/download/v0.4.1/artio_0.4.1_linux_amd64.tar.gz"
      sha256 "9959f28395b21d498a872532c9c6f4b844efb8ffe217912234c74f673a4da711"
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
