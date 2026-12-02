class PocketBox < Formula
  desc "Tiny Nokia-style terminal games and pets to play while your coding agent works"
  homepage "https://github.com/garimatanejaa/pocket-box"
  url "https://registry.npmjs.org/pocket-box/-/pocket-box-0.5.0.tgz"
  sha256 "6eb900cd8b83813695dd10c8600b93eb654e220d2da3cf0adf4c2232158e8112"
  license "MIT"

  depends_on "node"

  def install
    system "npm", "install", *std_npm_args
    bin.install_symlink libexec.glob("bin/*")
  end

  test do
    assert_equal version.to_s, shell_output("#{bin}/pocket-box --version").strip
    assert_match "UserPromptSubmit", shell_output("#{bin}/pocket-box hooks 2>/dev/null")
  end
end
