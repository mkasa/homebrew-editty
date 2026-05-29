# Homebrew formula for editty (builds from source).
#
# Users install with:
#
#     brew tap mkasa/editty
#     brew install editty
#
# When bumping the version, update the tag in `url` and recompute `sha256`:
#
#     curl -L https://github.com/mkasa/editty/archive/refs/tags/v0.1.0.tar.gz | shasum -a 256
#
class Editty < Formula
  desc "Terminal video editor using the kitty graphics protocol"
  homepage "https://github.com/mkasa/editty"
  url "https://github.com/mkasa/editty/archive/refs/tags/v0.1.0.tar.gz"
  sha256 "deb0b8b671d0af9d1872b2300839235fe2a7a5b41c0c18ab9ef1bd7c95e602c5"
  license "MIT"

  depends_on "rust" => :build
  depends_on "ffmpeg" # provides ffmpeg, ffprobe, ffplay at runtime

  def install
    # std_cargo_args == --locked --root #{prefix} --path . (needs Cargo.lock committed)
    system "cargo", "install", *std_cargo_args
  end

  def caveats
    <<~EOS
      editty renders video with the kitty graphics protocol, so run it in a bare
      kitty terminal window (https://sw.kovidgoyal.net/kitty/) — not inside
      tmux/screen, where the protocol does not work.
    EOS
  end

  test do
    assert_match "editty", shell_output("#{bin}/editty --help")
  end
end
