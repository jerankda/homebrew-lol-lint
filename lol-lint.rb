class LolLint < Formula
  desc "A strict linter for LOLCODE that validates syntax and semantics"
  homepage "https://github.com/jerankda/lol-lint"
  version "0.1.1"
  
  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/jerankda/lol-lint/releases/download/v0.1.1/lol-lint-macos-aarch64.tar.gz"
      sha256 "2822a02d9b1d1e98d3026000dd3a9c71227c28552f73caaec9af3831446ddfe1"
    else
      url "https://github.com/jerankda/lol-lint/releases/download/v0.1.1/lol-lint-macos-x86_64.tar.gz"
      sha256 "970ccc6c9e6d6c5c8b24964d3f55b020cfa0030c83d99e8dff6a621c8d1162b2"
    end
  end

  on_linux do
    url "https://github.com/jerankda/lol-lint/releases/download/v0.1.1/lol-lint-linux-x86_64.tar.gz"
    sha256 "7ecf3edb0201be32d0b32b02e22b9ad9fa09216116370f740ac4e8eb558462b3"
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
