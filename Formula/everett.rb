class Everett < Formula
  desc "Layer above every coding-agent session on your machine"
  homepage "https://github.com/raitoxlol/everett"
  version "2.6.1"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/raitoxlol/everett/releases/download/v2.6.1/everett-aarch64-apple-darwin.tar.gz"
      sha256 "df79118c3eaafb03baaee2e6dcff31e13dbe1b71a1c434816d4b35997e36841e"
    end
    on_intel do
      url "https://github.com/raitoxlol/everett/releases/download/v2.6.1/everett-x86_64-apple-darwin.tar.gz"
      sha256 "927a8fbc93709fde51aa0e953e51251f28faf1cff9ddaff262c05dccd07108f2"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/raitoxlol/everett/releases/download/v2.6.1/everett-aarch64-unknown-linux-musl.tar.gz"
      sha256 "9bf922810c35ea52332b212e69927afd24cc27404f76104c29fae1348e2159d9"
    end
    on_intel do
      url "https://github.com/raitoxlol/everett/releases/download/v2.6.1/everett-x86_64-unknown-linux-musl.tar.gz"
      sha256 "a79f09626af206cf560015c25e11bac537c5ca5a99b6c06b743192ff74a26fb7"
    end
  end

  def install
    bin.install "everett"
  end

  test do
    assert_equal "everett #{version}", shell_output("#{bin}/everett --version").lines.first.chomp
  end
end
