class Teresis < Formula
  include Language::Python::Virtualenv

  desc "Local, zero-dependency long-term memory for AI agents"
  homepage "https://www.raitox.tech/teresis"
  url "https://github.com/raitoxlol/teresis/releases/download/v0.6.5/teresis-0.6.5.tar.gz"
  sha256 "4a9a924c4549ac928b7c70dda1c26eb21e7f7a8c9019ef5a8abf5c4b0e1fbdcb"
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
