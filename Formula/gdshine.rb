class Gdshine < Formula
  desc "Fast linter and formatter for Godot's shading language"
  homepage "https://github.com/nitodeco/gdshine"
  version "0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/nitodeco/gdshine/releases/download/v0/gdshine-aarch64-apple-darwin.tar.gz"
      sha256 "da62947298583d900bd198a313e4792229f3b37957821e4edc997d0b95a0f970"
    end
    on_intel do
      url "https://github.com/nitodeco/gdshine/releases/download/v0/gdshine-x86_64-apple-darwin.tar.gz"
      sha256 "28c1d63e6f68c0c01ccfd59796a98c776ba8b0cb960144d6a22e225576a3dc95"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/nitodeco/gdshine/releases/download/v0/gdshine-aarch64-unknown-linux-musl.tar.gz"
      sha256 "ad93d33920ba5a648dcc2ba6562a386f6e2540baa02d17b084b7520c4d506e03"
    end
    on_intel do
      url "https://github.com/nitodeco/gdshine/releases/download/v0/gdshine-x86_64-unknown-linux-musl.tar.gz"
      sha256 "670ad099ea2745fa503dc07d1af96e82f5b92a5f9adeb112146d07fe682af45b"
    end
  end

  def install
    bin.install "gdshine"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/gdshine --version")
  end
end
