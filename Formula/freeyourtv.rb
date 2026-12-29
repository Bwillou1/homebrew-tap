class Freeyourtv < Formula
  desc "Live TV dashboard & installer for Android TV, Google TV, and Fire TV (no AI required)"
  homepage "https://github.com/Bwillou1/free-your-tv"
  url "https://github.com/Bwillou1/free-your-tv/archive/refs/tags/cli-v1.0.2.tar.gz"
  sha256 "6a11d27c296c2c513d090070e9a4f020c865e2e9716bad6fa5b683c38c418b27"
  version "1.0.2"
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
