class Teresis < Formula
  include Language::Python::Virtualenv

  desc "Local, zero-dependency long-term memory for AI agents"
  homepage "https://www.raitox.tech/teresis"
  url "https://files.pythonhosted.org/packages/e7/e4/ee5ff384ea6cf0dbc405baf04212436d51d3d095c0744dcd8ad3ea955c9d/teresis-0.9.1.tar.gz"
  sha256 "efac20983a614fea012d8f1cec1b35565d56734890b85a286c4da4cf4298595f"
  license "Apache-2.0"

  depends_on "python@3.13"

  def install
    virtualenv_install_with_resources
  end

  test do
    assert_equal "teresis #{version}", shell_output("#{bin}/teresis --version").strip

    out = shell_output("#{bin}/teresis stats --db #{testpath}/test.db --json")
    assert_match '"active": 0', out

    assert_match "usage: teresis serve", shell_output("#{bin}/teresis serve --help")
  end
end
