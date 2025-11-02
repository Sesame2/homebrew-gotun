class Gotun < Formula
  desc "Lightweight HTTP proxy over SSH"
  homepage "https://github.com/Sesame2/gotun"
  url "https://github.com/Sesame2/gotun/archive/refs/tags/v0.6.0.tar.gz"
  sha256 "58c9573ae8af40f1168e19000ab33bc15941871382d99990d530e93269bf83f4"
  license "MIT"

  livecheck do
    url :stable
    strategy :github_latest
  end

  depends_on "go" => :build

  def install
    ldflags = "-s -w -X main.Version=#{version}"
    system "go", "build", *std_go_args(output: bin/"gotun", ldflags: ldflags), "./cmd/gotun"
    generate_completions_from_executable(bin/"gotun", "completion", shells: [:bash, :zsh, :fish])
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/gotun --version")
  end
end
