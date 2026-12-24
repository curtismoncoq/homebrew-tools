class Noodle < Formula
  include Language::Python::Virtualenv

  desc "Grab, preview, edit and save the fonts a website loads"
  homepage "https://github.com/curtismoncoq/noodle"
  url "https://files.pythonhosted.org/packages/65/04/6044be63892a9d4e29d152f0d4f4a3da08b7f29d09317434b603d651957c/noodle_fonts-0.3.0.tar.gz"
  sha256 "ac4ee3363b80e41af4ca377ee33e9b4e33f2dbfe2e13eb23d8f738d1d7dd8d83"
  license all_of: ["MIT", "OFL-1.1", "Apache-2.0"]

  bottle do
    root_url "https://github.com/curtismoncoq/homebrew-tools/releases/download/noodle-0.3.0"
    sha256 cellar: :any_skip_relocation, arm64_tahoe:  "cfd7bad9d4243f6565eed15089c8998011953b12182a1a2115712b010ad0c49d"
    sha256 cellar: :any,                 x86_64_linux: "2ee007313fea2156a00b99e34c69301dd1aa3abbac7cd4bfcb75b079942cd3c6"
  end

  depends_on "node"
  depends_on "python@3.14"

  resource "brotli" do
    url "https://files.pythonhosted.org/packages/cf/81/1546c983678a9b4e77cb4718eaedd1b2caf24a6cdbf1eb8775938d22aff7/brotli-1.2.1.tar.gz"
    sha256 "02b2f7b5a83485efe448a44ddf7983def05c3bb1dcf917d4f7154070260e13de"
  end

  resource "fonttools" do
    url "https://files.pythonhosted.org/packages/06/7a/83dd380d74b56a57c3eafce90265035d8727469d05ca4d2942d14367a6c7/fonttools-4.69.1.tar.gz"
    sha256 "d09a2ea8ed4c71ac52e789ba9313da3e26cee3f812400d7e8a8b3a38d0f98dfe"
  end

  resource "greenlet" do
    url "https://files.pythonhosted.org/packages/3e/6e/0091f175ccd02b02bc8811bbcbcc6ac2e980be116e3b2f7a736ca322bf84/greenlet-3.5.6.tar.gz"
    sha256 "8e67c43bdfc88d5fee6db0d3e40175b362fc95fb85f0412d233b9b203c53a575"
  end

  resource "playwright" do
    url "https://files.pythonhosted.org/packages/0f/a8/a59cea22dfb51f0d57fe3c346a01838787bf1ea4be2e7c7aa469e4cc5478/playwright-1.66.1.tar.gz"
    sha256 "c9a5b33627171be1ad3c917b3712d6fa6d0a8bc18b43159c362da115ee79c231"
  end

  resource "zopfli" do
    url "https://files.pythonhosted.org/packages/74/21/3b6af43a663b22b00e738bb0642931a2579e15da6852613d56c6aa535d28/zopfli-0.4.3.tar.gz"
    sha256 "d3a50f91a13cea9bafe025de8fd87a005eb26de02a4f0c193127ddbf23ac8ebe"
  end

  def install
    venv = virtualenv_install_with_resources

    # Playwright's sdist has no bundled Node, so use Homebrew's
    bundled_node = venv.site_packages/"playwright/driver/node"
    ln_sf (formula_opt_bin("node")/"node").relative_path_from(bundled_node.dirname), bundled_node
  end

  def caveats
    <<~EOS
      noodle drives an installed Chromium browser: Chrome, Edge, Brave, Chromium,
      Vivaldi, Ardia or Dia. Without one, the first run offers to download Chromium.
    EOS
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/noodle --version")
    # Runs Playwright's driver through Homebrew's Node
    assert_match resource("playwright").version.to_s,
                 shell_output("#{libexec}/bin/python -m playwright --version")
    assert_match "not a web address", shell_output("#{bin}/noodle ftp://example.com 2>&1", 2)
  end
end
