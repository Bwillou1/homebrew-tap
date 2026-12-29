class Freeyourtv < Formula
  desc "Live TV dashboard & installer for Android TV, Google TV, and Fire TV (no AI required)"
  homepage "https://github.com/Bwillou1/free-your-tv"
  url "https://github.com/Bwillou1/free-your-tv/archive/refs/tags/cli-v1.0.4.tar.gz"
  sha256 "7994b518d4f768c8a295bb665bb72b772b81a14b6b76083620c69b191ae9bcc1"
  version "1.0.4"
  license "MIT"

  depends_on "go" => :build

  def install
    cd "cli" do
      system "go", "build", *std_go_args(ldflags: "-s -w -X main.version=#{version}"), "."
    end
  end

  test do
    assert_match "freeyourtv", shell_output("#{bin}/freeyourtv --version")
  end
end
