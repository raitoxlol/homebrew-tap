class Teresis < Formula
  include Language::Python::Virtualenv

  desc "Local, zero-dependency long-term memory for AI agents"
  homepage "https://www.raitox.tech/teresis"
  url "https://files.pythonhosted.org/packages/a7/a3/6166470e46cefab3a262f65189487fb4230eaa130f1af9eee98862670021/teresis-0.8.5.tar.gz"
  sha256 "7496820ec525bb6e09c05458f4a1955bb4d9a631c194588ae4e416dfc8e5ecbe"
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
