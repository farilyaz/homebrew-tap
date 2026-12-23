class Aheno < Formula
  desc "Load balancer for AI agents that keeps your Mac responsive"
  homepage "https://github.com/farilyaz/ahenobarbus"
  license "MIT"

  depends_on :macos

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/farilyaz/ahenobarbus/releases/download/v0.2.1/aheno-arm64.tar.gz"
      sha256 "b8ce9a9926a6f1eae276cde9854e05699c881527e46d1acd106e3b9d5a885d3f"
    else
      url "https://github.com/farilyaz/ahenobarbus/releases/download/v0.2.1/aheno-x86_64.tar.gz"
      sha256 "415f748f14997166628b6ff3c4873dd2f015bb86401355e31c949c939505f2cf"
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
