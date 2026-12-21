# Generated when a release of artio is published. Edits here are overwritten:
# change packaging/homebrew in https://github.com/ibrahimsn98/artio instead.
class Artio < Formula
  desc "Manage plugins, skills and MCP servers of your local coding agents"
  homepage "https://github.com/ibrahimsn98/artio"
  license "GPL-3.0-only"

  on_macos do
    on_arm do
      url "https://github.com/ibrahimsn98/artio/releases/download/v0.4.0/artio_0.4.0_darwin_arm64.tar.gz"
      sha256 "4077061ae54c3fbf9887965ee0dfe4d6950963dfeb46803677b3ed283b3201ee"
    end
    on_intel do
      url "https://github.com/ibrahimsn98/artio/releases/download/v0.4.0/artio_0.4.0_darwin_amd64.tar.gz"
      sha256 "96e76f6da27df3e4bd2af70614c69a2576f6cab9cd6124cba8a941d6dfc9795c"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/ibrahimsn98/artio/releases/download/v0.4.0/artio_0.4.0_linux_arm64.tar.gz"
      sha256 "24e1f69bae176ff6aca6186eb6fa57ed8695cbd0522c53aa55b7ad89f4efee91"
    end
    on_intel do
      url "https://github.com/ibrahimsn98/artio/releases/download/v0.4.0/artio_0.4.0_linux_amd64.tar.gz"
      sha256 "4438c602882b23327bc55b3ee207c116b6f98f1f05ee6e78b1ef3598aa02e904"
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
