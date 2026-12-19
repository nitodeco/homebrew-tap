class Gdshine < Formula
  desc "Fast linter and formatter for Godot's shading language"
  homepage "https://github.com/nitodeco/gdshine"
  version "0.2.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/nitodeco/gdshine/releases/download/v0.2.0/gdshine-aarch64-apple-darwin.tar.gz"
      sha256 "1e64eef93e710a447414a65890ab3ab4fb34e0bba1fde91d4fc52f282ff2af94"
    end
    on_intel do
      url "https://github.com/nitodeco/gdshine/releases/download/v0.2.0/gdshine-x86_64-apple-darwin.tar.gz"
      sha256 "bdd33118203a4a1cb727ab0013ba0a7582f6022e5066010cf692e471a1b44f79"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/nitodeco/gdshine/releases/download/v0.2.0/gdshine-aarch64-unknown-linux-musl.tar.gz"
      sha256 "fd8a75fea54da46bde532bda249680904825c4de981ef8690c9dd793eee83936"
    end
    on_intel do
      url "https://github.com/nitodeco/gdshine/releases/download/v0.2.0/gdshine-x86_64-unknown-linux-musl.tar.gz"
      sha256 "98caaa7516e5a55746f8fc8e8768168afdaf73ccf8a241049bbb9262800e1155"
    end
  end

  def install
    bin.install "gdshine"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/gdshine --version")
  end
end
