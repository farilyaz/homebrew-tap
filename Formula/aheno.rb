class Aheno < Formula
  desc "Load balancer for AI agents that keeps your Mac responsive"
  homepage "https://github.com/farilyaz/ahenobarbus"
  version "0.2.0"
  license "MIT"

  depends_on :macos

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/farilyaz/ahenobarbus/releases/download/v0.2.0/aheno-arm64.tar.gz"
      sha256 "e96c601f6566087f0d7954d5110b517b05b37babe3ed55b23e1c2aba79322df9"
    else
      url "https://github.com/farilyaz/ahenobarbus/releases/download/v0.2.0/aheno-x86_64.tar.gz"
      sha256 "7892636f7c665affb057a1a34a63fa7bc15a53e89af9da7971403313f2a25009"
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
