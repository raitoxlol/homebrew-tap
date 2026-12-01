class Everett < Formula
  desc "Layer above every coding-agent session on your machine"
  homepage "https://github.com/raitoxlol/everett"
  version "2.5.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/raitoxlol/everett/releases/download/v2.5.0/everett-aarch64-apple-darwin.tar.gz"
      sha256 "6bf4f19800ef29d06e4974bd7e4b3b036bdbd7931470dff24540109c4e166ce0"
    end
    on_intel do
      url "https://github.com/raitoxlol/everett/releases/download/v2.5.0/everett-x86_64-apple-darwin.tar.gz"
      sha256 "eab2fa5d3037f8e1f39128dc4ff34b677b50bc8c6fe59608ca94b6a78f326154"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/raitoxlol/everett/releases/download/v2.5.0/everett-aarch64-unknown-linux-musl.tar.gz"
      sha256 "c970345caebb5278794b2b5cfc80a8ba3a44300854bbfbd20e2dfa68e43a8c96"
    end
    on_intel do
      url "https://github.com/raitoxlol/everett/releases/download/v2.5.0/everett-x86_64-unknown-linux-musl.tar.gz"
      sha256 "b5586d24c2054b4dcfffc95a6277871263cf1961b40b307e79b04702e4152793"
    end
  end

  def install
    bin.install "everett"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/everett --version")
  end
end
