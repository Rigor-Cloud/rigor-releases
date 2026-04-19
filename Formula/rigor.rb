class Rigor < Formula
  desc "Epistemic constraint enforcement for AI agents"
  homepage "https://github.com/Rigor-Cloud/rigor-releases"
  version "0.1.0"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/Rigor-Cloud/rigor-releases/releases/download/v0.1.0/rigor-0.1.0-aarch64-apple-darwin.tar.gz"
      sha256 "eeffa9e4d7e3a3844b2275eede2b24b2fd1464e616b3b99131aa60d0c56dff18"
    end
  end

  def install
    bin.install "rigor"
  end

  def post_install
    ohai "rigor installed! Quick start:"
    ohai "  rigor serve --background"
    ohai "  rigor setup"
    ohai "  Dashboard: http://rigor.local:8787"
  end

  test do
    assert_match "rigor", shell_output("#{bin}/rigor --help")
  end
end
