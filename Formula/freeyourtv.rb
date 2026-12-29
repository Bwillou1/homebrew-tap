class Freeyourtv < Formula
  desc "Live TV dashboard & installer for Android TV, Google TV, and Fire TV (no AI required)"
  homepage "https://github.com/Bwillou1/free-your-tv"
  url "https://github.com/Bwillou1/free-your-tv/archive/refs/tags/cli-v1.0.5.tar.gz"
  sha256 "e3b0c44298fc1c149afbf4c8996fb92427ae41e4649b934ca495991b7852b855"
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
