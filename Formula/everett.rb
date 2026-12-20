class Everett < Formula
  desc "Let your agents talk to each other across sessions and machines"
  homepage "https://github.com/raitoxlol/everett"
  version "2.9.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/raitoxlol/everett/releases/download/v2.9.0/everett-aarch64-apple-darwin.tar.gz"
      sha256 "97170a7b3f36d333d63397b16da662647e235a8029765b8f319eee1978df514e"
    end
    on_intel do
      url "https://github.com/raitoxlol/everett/releases/download/v2.9.0/everett-x86_64-apple-darwin.tar.gz"
      sha256 "4e33c1666b36783f5119473b6f48fc48d9ca390e4f3455abcc54d45735f0ec61"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/raitoxlol/everett/releases/download/v2.9.0/everett-aarch64-unknown-linux-musl.tar.gz"
      sha256 "b0f6e67b5e075fe58e750c3bf9d681727b3c916badc8a1367cb6a0b03ebe1615"
    end
    on_intel do
      url "https://github.com/raitoxlol/everett/releases/download/v2.9.0/everett-x86_64-unknown-linux-musl.tar.gz"
      sha256 "c9ab1b8f708fe1ffd337bf26609ffc72483b8c411686162a7e468ea8f8ded5ac"
    end
  end

  def install
    bin.install "everett"
  end

  test do
    assert_equal "everett #{version}", shell_output("#{bin}/everett --version").lines.first.chomp
  end
end
