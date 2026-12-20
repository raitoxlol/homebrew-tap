class Everett < Formula
  desc "Let your agents talk to each other across sessions and machines"
  homepage "https://github.com/raitoxlol/everett"
  version "2.8.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/raitoxlol/everett/releases/download/v2.8.0/everett-aarch64-apple-darwin.tar.gz"
      sha256 "ff6b882d58b1c6e5ee2570ca9d9d40e55ad6dd66f9e8fdc2587dd4acaa07139e"
    end
    on_intel do
      url "https://github.com/raitoxlol/everett/releases/download/v2.8.0/everett-x86_64-apple-darwin.tar.gz"
      sha256 "5cda15a5cf7bdb7dd70a7f13d80e8f78bf8759a97fac989eaf7309e441fe8b3b"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/raitoxlol/everett/releases/download/v2.8.0/everett-aarch64-unknown-linux-musl.tar.gz"
      sha256 "51647e485dea5d9cc96c161b53d61f6029e204012e3f9c95bb7f0ef43f596654"
    end
    on_intel do
      url "https://github.com/raitoxlol/everett/releases/download/v2.8.0/everett-x86_64-unknown-linux-musl.tar.gz"
      sha256 "d0b290fb209c7453032798e46e4994c0d423a2943dcd13d540f2369bbbefc540"
    end
  end

  def install
    bin.install "everett"
  end

  test do
    assert_equal "everett #{version}", shell_output("#{bin}/everett --version").lines.first.chomp
  end
end
