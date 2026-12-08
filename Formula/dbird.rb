class Dbird < Formula
  desc "Fully playable terminal recreation of the classic Flappy Bird game"
  homepage "https://github.com/leduftw/dbird"
  version "1.5.0"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/leduftw/dbird/releases/download/v1.5.0/dbird-macos-arm64.zip"
      sha256 "9470f4b8150b6f25bdc5ed9b63cacaaf8a888ad8aaa2265654606d10f6636025"
    else
      url "https://github.com/leduftw/dbird/releases/download/v1.5.0/dbird-macos-x64.zip"
      sha256 "1fd518a02e3aec6c2ebc7a47e960b37ec8e17fd34209ba5c9161cfecd7f02ed3"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/leduftw/dbird/releases/download/v1.5.0/dbird-linux-arm64.tar.gz"
      sha256 "82c0f90c249083f174d9c398931a6c561615fa235daacadfde61a819ff976675"
    else
      url "https://github.com/leduftw/dbird/releases/download/v1.5.0/dbird-linux-x64.tar.gz"
      sha256 "6e7a30545431ea0e6b594c57cd23ebdac6e7da324427f914faf50c235bfe8cb8"
    end
  end

  def install
    bin.install "dbird"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/dbird --version")
  end
end
