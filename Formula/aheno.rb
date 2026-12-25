class Aheno < Formula
  desc "Load balancer for AI agents that keeps your Mac responsive"
  homepage "https://github.com/farilyaz/ahenobarbus"
  license "MIT"

  depends_on :macos

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/farilyaz/ahenobarbus/releases/download/v0.4.3/aheno-arm64.tar.xz"
      sha256 "1518f0c4b38bba72d3d48d15438bc351845eb5e6b3dffffec40fdfa14ec60022"
    else
      url "https://github.com/farilyaz/ahenobarbus/releases/download/v0.4.3/aheno-x86_64.tar.xz"
      sha256 "18ca6820ada6c74891088cd7dcb4a554785c0beec7eab116686ccc24ac6f0064"
    end
  end

  def install
    bin.install "aheno"
    generate_completions_from_executable(bin/"aheno", "completions")
  end

  def caveats
    <<~EOS
      Turn it on. It asks one question:
        aheno setup
      Before you uninstall, turn it off:
        aheno uninstall
    EOS
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/aheno --version")
  end
end
