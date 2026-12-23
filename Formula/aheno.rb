class Aheno < Formula
  desc "Load balancer for AI agents that keeps your Mac responsive"
  homepage "https://github.com/farilyaz/ahenobarbus"
  license "MIT"

  depends_on :macos

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/farilyaz/ahenobarbus/releases/download/v0.2.2/aheno-arm64.tar.gz"
      sha256 "8f09a331d7eb0d35d077e0ac0ad3e8da7472a0973fa08f95ae1d28bdb04f2587"
    else
      url "https://github.com/farilyaz/ahenobarbus/releases/download/v0.2.2/aheno-x86_64.tar.gz"
      sha256 "f1a8449dc9f594b281aca67a656ac12c3799532192110d7de9c96b1bd40552e8"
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
