class Everett < Formula
  desc "Layer above every coding-agent session on your machine"
  homepage "https://github.com/raitoxlol/everett"
  version "2.4.1"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/raitoxlol/everett/releases/download/v2.4.1/everett-aarch64-apple-darwin.tar.gz"
      sha256 "a9fb5bf1ca8f55dd7bd64b561844591edf238c06685a6b3de6108aca995b4056"
    end
    on_intel do
      url "https://github.com/raitoxlol/everett/releases/download/v2.4.1/everett-x86_64-apple-darwin.tar.gz"
      sha256 "b0d0b8d37a93eb4004cd2df75ecc480d25b31e8aa3310ecb2997a3e7d5e9112d"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/raitoxlol/everett/releases/download/v2.4.1/everett-aarch64-unknown-linux-musl.tar.gz"
      sha256 "4175a67b02511b921b4971b6e82db7c3a6746ce4bac9b7f4f1c0764dc4423044"
    end
    on_intel do
      url "https://github.com/raitoxlol/everett/releases/download/v2.4.1/everett-x86_64-unknown-linux-musl.tar.gz"
      sha256 "ef3eb4503c37b938556536bad7320b5ccc2a41d9d93f9b7f9716d19bf5d2bfc7"
    end
  end

  def install
    bin.install "everett"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/everett --version")
  end
end
