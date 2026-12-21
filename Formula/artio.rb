# Generated when a release of artio is published. Edits here are overwritten:
# change packaging/homebrew in https://github.com/ibrahimsn98/artio instead.
class Artio < Formula
  desc "Manage plugins, skills and MCP servers of your local coding agents"
  homepage "https://github.com/ibrahimsn98/artio"
  license "GPL-3.0-only"

  on_macos do
    on_arm do
      url "https://github.com/ibrahimsn98/artio/releases/download/v0.3.0/artio_0.3.0_darwin_arm64.tar.gz"
      sha256 "4dfded4ac14ebe4aa4274d921e7b22beca5179103f49facc9146187db8d7b342"
    end
    on_intel do
      url "https://github.com/ibrahimsn98/artio/releases/download/v0.3.0/artio_0.3.0_darwin_amd64.tar.gz"
      sha256 "5dc69517963201799fd0c61027dfd2748fab367296d5dab003f5efbf0c327a66"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/ibrahimsn98/artio/releases/download/v0.3.0/artio_0.3.0_linux_arm64.tar.gz"
      sha256 "a8501fbd3868d8474d750c424f0cb6b85547836639dbe8f79d94996ae95db17f"
    end
    on_intel do
      url "https://github.com/ibrahimsn98/artio/releases/download/v0.3.0/artio_0.3.0_linux_amd64.tar.gz"
      sha256 "86d3cf0acbd1ac824b4fdc1a6a3b063df7482b218b8f92cc8738b103b7581f82"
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
