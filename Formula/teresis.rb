class Teresis < Formula
  include Language::Python::Virtualenv

  desc "Local, zero-dependency long-term memory for AI agents"
  homepage "https://www.raitox.tech/teresis"
  url "https://github.com/raitoxlol/teresis/releases/download/v0.6.1/teresis-0.6.1.tar.gz"
  sha256 "31da16911d0dfa3e44c29a454748473989ad55a1910ad381303ee16226dde1bd"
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
