class Spcli < Formula
  desc "Forward commands to the Spotify desktop CLI"
  homepage "https://github.com/StreetCornelia/brew-tools/tree/main/spcli"
  version "0.1.0"

  on_arm do
    url "https://github.com/StreetCornelia/brew-tools/releases/download/v0.1.0/spcli_0.1.0_darwin_arm64.tar.gz"
    sha256 "c85c0b9566f782f1bc9344e7d93e51c47ae93732ed1de2d8a0c993a5392e8aff"
  end

  on_intel do
    url "https://github.com/StreetCornelia/brew-tools/releases/download/v0.1.0/spcli_0.1.0_darwin_amd64.tar.gz"
    sha256 "eccd5419ad29da04df752f922fe75db221dd31836c10d24513e1b31b412ca411"
  end

  depends_on :macos

  def install
    bin.install "spcli"
  end

  test do
    ENV["SPOTIFY_CLI_PATH"] = "/bin/echo"
    assert_equal "hello", shell_output("#{bin}/spcli hello").strip
  end
end
