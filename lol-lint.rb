class LolLint < Formula
  desc "A strict linter for LOLCODE that validates syntax and semantics"
  homepage "https://github.com/jerankda/lol-lint"
  version "0.1.1"
  
  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/jerankda/lol-lint/releases/download/v0.1.1/lol-lint-aarch64-apple-darwin.tar.gz"
      sha256 "PLACEHOLDER_ARM64_MACOS_SHA256"
    else
      url "https://github.com/jerankda/lol-lint/releases/download/v0.1.1/lol-lint-x86_64-apple-darwin.tar.gz"
      sha256 "PLACEHOLDER_X86_64_MACOS_SHA256"
    end
  end

  on_linux do
    url "https://github.com/jerankda/lol-lint/releases/download/v0.1.1/lol-lint-x86_64-unknown-linux-gnu.tar.gz"
    sha256 "PLACEHOLDER_X86_64_LINUX_SHA256"
  end

  def install
    bin.install "lol-lint"
  end

  test do
    (testpath/"test.lol").write <<~EOS
      HAI 1.2
      VISIBLE "Hello World"
      KTHXBYE
    EOS
    system "#{bin}/lol-lint", "test.lol"
  end
end
