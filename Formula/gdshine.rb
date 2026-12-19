class Gdshine < Formula
  desc "Fast linter and formatter for Godot's shading language"
  homepage "https://github.com/nitodeco/gdshine"
  version "0.1.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/nitodeco/gdshine/releases/download/v0.1.0/gdshine-aarch64-apple-darwin.tar.gz"
      sha256 "0b1e2f8becd6eabbc779863586fb98aaaa14cf5f5dffcf280a14c0d31d6391e5"
    end
    on_intel do
      url "https://github.com/nitodeco/gdshine/releases/download/v0.1.0/gdshine-x86_64-apple-darwin.tar.gz"
      sha256 "e871d0f5ca5b934b0a7915ca9606bfcac95a49830c48e82c6e7c7986fe3ab961"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/nitodeco/gdshine/releases/download/v0.1.0/gdshine-aarch64-unknown-linux-musl.tar.gz"
      sha256 "ea6c2f91632ea41830333e672e4308d70776c8270e746df150117ada11bc38ca"
    end
    on_intel do
      url "https://github.com/nitodeco/gdshine/releases/download/v0.1.0/gdshine-x86_64-unknown-linux-musl.tar.gz"
      sha256 "e9a42b450ddd6a74d8fa4b4607c919630fc2762112f0a0b2a00e27bbc40c16ab"
    end
  end

  def install
    bin.install "gdshine"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/gdshine --version")
  end
end
