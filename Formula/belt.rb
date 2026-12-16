# Homebrew formula for belt, rendered by .github/workflows/belt-release.yml
# (the version, and each archive's checksum from its .sha256 file) and
# attached to the release as belt.rb, ready to be copied into a tap as
# Formula/belt.rb.
class Belt < Formula
  desc "Distribute CI and heavy commands across your own machines"
  homepage "https://github.com/t09tanaka/belt-ci"
  version "0.7.4"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/t09tanaka/belt-ci/releases/download/v0.7.4/belt-v0.7.4-aarch64-apple-darwin.tar.gz"
      sha256 "b413478d7f8bddd9231839c578fda71ec7b27ad3869e30a00183fec59b5fde61"
    end
    on_intel do
      url "https://github.com/t09tanaka/belt-ci/releases/download/v0.7.4/belt-v0.7.4-x86_64-apple-darwin.tar.gz"
      sha256 "b9ed2a9099a4597917611a2dd2f1cc6350b65224d369ad379eada5f589eae40e"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/t09tanaka/belt-ci/releases/download/v0.7.4/belt-v0.7.4-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "3b00531e3d99b46930d8f10a717d01fa32aec0adeacff0d15afd6f3000ad6d91"
    end
    on_intel do
      url "https://github.com/t09tanaka/belt-ci/releases/download/v0.7.4/belt-v0.7.4-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "436aa4480ab36e71002f1cfe61491a7a348415a8dac1a5c66cfa5a085ccb2df0"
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
