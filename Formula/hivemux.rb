# Homebrew formula. Put this in a tap repository named hivemux/homebrew-tap
# (Formula/hivemux.rb), then:  brew install hivemux/tap/hivemux && hivemux setup
# Update url + sha256 for each release:
#   curl -sL https://github.com/hivemux/hivemux/archive/refs/tags/vX.Y.Z.tar.gz | shasum -a 256
class Hivemux < Formula
  desc "See and switch between every Claude Code session from one tmux sidebar"
  homepage "https://hivemux.dev"
  url "https://github.com/hivemux/hivemux/archive/refs/tags/v0.1.133.tar.gz"
  sha256 "eb93ffcec2befa154b5f03c7f87b677854ac12e0a4d36985e47e5c54eb4be72a"
  license "MIT"
  head "https://github.com/hivemux/hivemux.git", branch: "main"

  depends_on "jq"
  depends_on :macos
  depends_on "python@3.13" # the API-key terminal (Agent SDK) needs Python 3.10+; macOS ships 3.9
  depends_on "qrencode"
  depends_on "tmux"

  def install
    libexec.install "bin", "share", "examples"
    # link every command (hivemux-panes list, hivemux-sidebar fix ... are used for troubleshooting)
    (libexec/"bin").children.each { |f| bin.install_symlink f if f.extname != ".py" }
  end

  def caveats
    <<~EOS
      Finish the setup (adds hivemux to ~/.tmux.conf, Ghostty and Claude Code hooks):
        hivemux setup
      Later updates: hivemux update (or click the update line at the bottom of the sidebar).
      Guide: https://hivemux.dev/docs/
    EOS
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/hivemux version")
  end
end
