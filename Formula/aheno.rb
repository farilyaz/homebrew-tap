class Aheno < Formula
  desc "Load balancer for AI agents that keeps your Mac responsive"
  homepage "https://github.com/farilyaz/ahenobarbus"
  license "MIT"

  depends_on :macos

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/farilyaz/ahenobarbus/releases/download/v0.3.1/aheno-arm64.tar.xz"
      sha256 "687710f5afc489a5d17f651b19ab02fbf7de900e69fb55ba559ff3cb6f71e37c"
    else
      url "https://github.com/farilyaz/ahenobarbus/releases/download/v0.3.1/aheno-x86_64.tar.xz"
      sha256 "875647ce6acae56d99af0ca8a842724665c75754147a09a42aec9ea8cab785f7"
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
