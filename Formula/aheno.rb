class Aheno < Formula
  desc "Load balancer for AI agents that keeps your Mac responsive"
  homepage "https://github.com/farilyaz/ahenobarbus"
  license "MIT"

  depends_on :macos

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/farilyaz/ahenobarbus/releases/download/v0.4.2/aheno-arm64.tar.xz"
      sha256 "1dc2277f572bcb685fed12867e6aa3c2fd68ce36891c209e685425cd88629d0c"
    else
      url "https://github.com/farilyaz/ahenobarbus/releases/download/v0.4.2/aheno-x86_64.tar.xz"
      sha256 "5d9db9dabd5115cf7d7d88a220190be0a697c07a2aceb7574a46a8060661a540"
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
