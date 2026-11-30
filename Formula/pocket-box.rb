class PocketBox < Formula
  desc "Tiny Nokia-style terminal games and pets to play while your coding agent works"
  homepage "https://github.com/garimatanejaa/pocket-box"
  url "https://registry.npmjs.org/pocket-box/-/pocket-box-0.2.0.tgz"
  sha256 "acc2f76ad5085b4813e3e937e8b6ee0d671a77a2fdc1527f9532ad1e9fcd641e"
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
