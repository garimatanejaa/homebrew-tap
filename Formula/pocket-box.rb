class PocketBox < Formula
  desc "Tiny Nokia-style terminal games and pets to play while your coding agent works"
  homepage "https://github.com/garimatanejaa/pocket-box"
  url "https://registry.npmjs.org/pocket-box/-/pocket-box-0.2.2.tgz"
  sha256 "fc2611f0343856415c922903772d82939b489d150f88d166d793e6823b397384"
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
