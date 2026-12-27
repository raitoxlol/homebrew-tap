class Teresis < Formula
  include Language::Python::Virtualenv

  desc "Local, zero-dependency long-term memory for AI agents"
  homepage "https://www.raitox.tech/teresis"
  url "https://files.pythonhosted.org/packages/c6/e7/ffc887cab7e9c67280d4623368268b0cbc80d5482ac088b8daf07c1c0e00/teresis-0.9.0.tar.gz"
  sha256 "af3c7b84045319926012f50e5227caa6efd3d6d65f892539ab52d87a57f1a12a"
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
