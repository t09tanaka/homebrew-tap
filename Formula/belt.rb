# Homebrew formula for belt, rendered by .github/workflows/belt-release.yml
# (the version, and each archive's checksum from its .sha256 file) and
# attached to the release as belt.rb, ready to be copied into a tap as
# Formula/belt.rb.
class Belt < Formula
  desc "Distribute CI and heavy commands across your own machines"
  homepage "https://github.com/t09tanaka/belt-ci"
  version "0.7.5"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/t09tanaka/belt-ci/releases/download/v0.7.5/belt-v0.7.5-aarch64-apple-darwin.tar.gz"
      sha256 "5a3331a72174b5acdec595e9867350a834971dae703f30f7afc750822255c278"
    end
    on_intel do
      url "https://github.com/t09tanaka/belt-ci/releases/download/v0.7.5/belt-v0.7.5-x86_64-apple-darwin.tar.gz"
      sha256 "2cddd51afb3db57d066ea77d6764e5d911600c755ec9d6a233cc40a5acb1c17b"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/t09tanaka/belt-ci/releases/download/v0.7.5/belt-v0.7.5-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "1eddb0ac19a6201f94922af22372ca81cfa3c02060f39d295e3e63e5bcb6c02b"
    end
    on_intel do
      url "https://github.com/t09tanaka/belt-ci/releases/download/v0.7.5/belt-v0.7.5-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "8a7c222bd29a902e0801b916f43ce70983caca3600aa4b27646569c73572f5a0"
    end
  end

  def install
    bin.install "belt"
    generate_completions_from_executable(bin/"belt", "completions")
  end

  test do
    assert_match "belt #{version}", shell_output("#{bin}/belt --version")
  end
end
