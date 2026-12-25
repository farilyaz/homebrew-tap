class Aheno < Formula
  desc "Load balancer for AI agents that keeps your Mac responsive"
  homepage "https://github.com/farilyaz/ahenobarbus"
  license "MIT"

  depends_on :macos

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/farilyaz/ahenobarbus/releases/download/v0.4.0/aheno-arm64.tar.xz"
      sha256 "56e5056adb0b9d1573ae5c8cc46453809dbe38c3e494a9150c27dde3a3b7a9fb"
    else
      url "https://github.com/farilyaz/ahenobarbus/releases/download/v0.4.0/aheno-x86_64.tar.xz"
      sha256 "fc92609809e1a6c3e9aa10eaadbb377f65b49b9e37fdf0647869458cfdc85851"
    end
  end

  def install
    bin.install "aheno"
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
