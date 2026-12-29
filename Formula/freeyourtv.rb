class Freeyourtv < Formula
  desc "Live TV dashboard & installer for Android TV, Google TV, and Fire TV (no AI required)"
  homepage "https://github.com/Bwillou1/free-your-tv"
  url "https://github.com/Bwillou1/free-your-tv/archive/refs/tags/cli-v1.0.5.tar.gz"
  sha256 "fe611c27b2cf6bb2116bf4fbe819d983342bf6be913ca2b9f2f0c6f9a2b0e76e"
  version "1.0.5"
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
