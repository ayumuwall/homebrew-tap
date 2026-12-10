class OpenspecJ < Formula
  desc "Japanese localization of OpenSpec for spec-driven development"
  homepage "https://github.com/ayumuwall/OpenSpec-J"
  url "https://registry.npmjs.org/@ayumuwall/openspec/-/openspec-2.3.0.tgz"
  version "2.3.0"
  sha256 "9e16d737f844658a25348c1c4c2910ddf1abc70ed4fba9b370b0a172096f5fbc"
  license "MIT"

  depends_on "node"
  conflicts_with "openspec", because: "both install the openspec executable"

  def install
    system "npm", "install", *std_npm_args
    bin.install_symlink libexec.glob("bin/*")
    generate_completions_from_executable(bin/"openspec", "completion", "generate")
  end

  test do
    assert_equal version.to_s, shell_output("#{bin}/openspec --version").strip
    assert_match "バージョン", shell_output("#{bin}/openspec version --help")
    system bin/"openspec", "init", "--tools", "none"
    assert_path_exists testpath/"openspec"
  end
end
