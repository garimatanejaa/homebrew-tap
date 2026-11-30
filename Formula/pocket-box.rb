class PocketBox < Formula
  desc "Tiny Nokia-style terminal games and pets to play while your coding agent works"
  homepage "https://github.com/garimatanejaa/pocket-box"
  url "https://registry.npmjs.org/pocket-box/-/pocket-box-0.2.1.tgz"
  sha256 "ad3a4c63f58627af27266cd087dad36f89ff1eff2213c68ed41aadfddb182c64"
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
