class Aheno < Formula
  desc "Load balancer for AI agents that keeps your Mac responsive"
  homepage "https://github.com/farilyaz/ahenobarbus"
  license "MIT"

  depends_on :macos

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/farilyaz/ahenobarbus/releases/download/v0.4.1/aheno-arm64.tar.xz"
      sha256 "88c21f9f08cf24ac977d872ee4435a52766a84ce2057e449c1f96844bf8c147a"
    else
      url "https://github.com/farilyaz/ahenobarbus/releases/download/v0.4.1/aheno-x86_64.tar.xz"
      sha256 "3694c5b81deda9c4b81cd10bf16af046691fa56fc05016c4841671dff39f4001"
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
