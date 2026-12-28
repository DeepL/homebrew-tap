class DeeplCli < Formula
  desc "Translate, improve and localize text with the DeepL API"
  homepage "https://github.com/DeepL/deepl-cli"
  url "https://registry.npmjs.org/@deepl/cli/-/cli-2.0.2.tgz"
  sha256 "70ca120f76844a4369178af9f3a010dd7b45a81cb607f4a7d18c71e099159814"
  license "MIT"

  livecheck do
    url :stable
  end

  depends_on "node"

  def install
    system "npm", "install", *std_npm_args
    bin.install_symlink libexec.glob("bin/*")
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/deepl --version")

    ENV["DEEPL_CONFIG_DIR"] = testpath
    ENV.delete "DEEPL_API_KEY"
    output = shell_output("#{bin}/deepl translate Hello --to de 2>&1", 2)
    assert_match(/api key/i, output)
  end
end
