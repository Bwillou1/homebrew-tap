class Freeyourtv < Formula
  desc "Live TV dashboard & installer for Android TV, Google TV, and Fire TV (no AI required)"
  homepage "https://github.com/Bwillou1/free-your-tv"
  url "https://github.com/Bwillou1/free-your-tv/archive/refs/tags/cli-v1.0.3.tar.gz"
  sha256 "b3cba039b4d16cb328e0f7f65beec41b8c03f80945a889b0459b83346f96e474"
  version "1.0.3"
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
