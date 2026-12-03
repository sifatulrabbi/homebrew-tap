class SifatulStack < Formula
  desc "Install skills, sub-agents, and instructions into AI coding harnesses"
  homepage "https://github.com/sifatulrabbi/sifatul-stack"
  url "https://github.com/sifatulrabbi/sifatul-stack/archive/refs/tags/v0.2.0.tar.gz"
  sha256 "96cf53e6a3fe6fdb97180eb090ac996583d237bd02f4ca3abe711b81f6329012"
  license "MIT"
  head "https://github.com/sifatulrabbi/sifatul-stack.git", branch: "main"

  livecheck do
    url :stable
    strategy :github_latest
  end

  depends_on "go" => :build

  def install
    cd "cli" do
      system "go", "build", *std_go_args(ldflags: "-X main.version=#{version}"), "./cmd/sifatul-stack"
    end
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/sifatul-stack --version")
  end
end
