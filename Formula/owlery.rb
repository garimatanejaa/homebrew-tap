class Owlery < Formula
  desc "News in your Claude Code and Codex status line, to read while they work"
  homepage "https://github.com/garimatanejaa/owlery"
  url "https://github.com/garimatanejaa/owlery/archive/refs/tags/v0.1.1.tar.gz"
  sha256 "ec84204c176740f9b5d6a7cc2c821d22ae06cf488c0356297bae6199670294c2"
  license "MIT"

  depends_on "node"

  def install
    system "npm", "install", *std_npm_args
    bin.install_symlink libexec.glob("bin/*")
  end

  def caveats
    <<~EOS
      To add the news to your status line, run:
        owlery install
      Before removing owlery, take it out again with:
        owlery uninstall
    EOS
  end

  test do
    ENV["OWLERY_HOME"] = testpath/".owlery"
    assert_equal version.to_s, shell_output("#{bin}/owlery --version").strip
    assert_match "No stories yet", shell_output("#{bin}/owlery list")
  end
end
