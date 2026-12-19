class Everett < Formula
  desc "Let your agents talk to each other across sessions and machines"
  homepage "https://github.com/raitoxlol/everett"
  version "2.7.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/raitoxlol/everett/releases/download/v2.7.0/everett-aarch64-apple-darwin.tar.gz"
      sha256 "7c71df4cf449cdb5a6fee6811b0f8bcde91b99f2e4f91019941ab8536897bbef"
    end
    on_intel do
      url "https://github.com/raitoxlol/everett/releases/download/v2.7.0/everett-x86_64-apple-darwin.tar.gz"
      sha256 "62bc6f486aadb49993d6f2bcce57cf623e5e819cfdfda3d438da6e2bc727475f"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/raitoxlol/everett/releases/download/v2.7.0/everett-aarch64-unknown-linux-musl.tar.gz"
      sha256 "06a48fd05a30a3d1856e9c3cc1a25f1baa653706b9ce100c0f68b7b0649997b4"
    end
    on_intel do
      url "https://github.com/raitoxlol/everett/releases/download/v2.7.0/everett-x86_64-unknown-linux-musl.tar.gz"
      sha256 "3447fa4c1c6f5360dda06fcca47390bcca0b95dffe7a9291a2f673f2540699ce"
    end
  end

  def install
    bin.install "everett"
  end

  test do
    assert_equal "everett #{version}", shell_output("#{bin}/everett --version").lines.first.chomp
  end
end
