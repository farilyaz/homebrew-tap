class Aheno < Formula
  desc "Load balancer for AI agents that keeps your Mac responsive"
  homepage "https://github.com/farilyaz/ahenobarbus"
  license "MIT"

  depends_on :macos

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/farilyaz/ahenobarbus/releases/download/v0.3.0/aheno-arm64.tar.gz"
      sha256 "1a19715e842e23727b4450b2ff358a18bef5bcc8479bea7f98b277c71ced440c"
    else
      url "https://github.com/farilyaz/ahenobarbus/releases/download/v0.3.0/aheno-x86_64.tar.gz"
      sha256 "2aec9943cb4b60608ae5e922b092be1cd94662299481478d6159a3b127103d6b"
    end
  end

  def install
    bin.install "aheno"
  end

  def caveats
    <<~EOS
      Turn protection on, now and after every login:
        aheno install
      Let your agents take turns too:
        aheno setup
      Before you uninstall, turn it off:
        aheno uninstall
    EOS
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/aheno --version")
  end
end
