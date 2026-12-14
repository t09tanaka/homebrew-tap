# Homebrew formula for belt, rendered by .github/workflows/belt-release.yml
# (the version, and each archive's checksum from its .sha256 file) and
# attached to the release as belt.rb, ready to be copied into a tap as
# Formula/belt.rb.
class Belt < Formula
  desc "Distribute CI and heavy commands across your own machines"
  homepage "https://github.com/t09tanaka/belt-ci"
  version "0.7.3"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/t09tanaka/belt-ci/releases/download/v0.7.3/belt-v0.7.3-aarch64-apple-darwin.tar.gz"
      sha256 "63ce073caff6b82a4be9746b5e6a1daab50ccdd944e07fc374ddb4fe7a829994"
    end
    on_intel do
      url "https://github.com/t09tanaka/belt-ci/releases/download/v0.7.3/belt-v0.7.3-x86_64-apple-darwin.tar.gz"
      sha256 "03611c5177b6665d369d9147cedb2fb490dccb5ff3756204eb5b35f3fefacc80"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/t09tanaka/belt-ci/releases/download/v0.7.3/belt-v0.7.3-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "8840a8e6f6c73ef0c45e1a3ea183cbb414b50ae3ce19ce539b3d44af063981c4"
    end
    on_intel do
      url "https://github.com/t09tanaka/belt-ci/releases/download/v0.7.3/belt-v0.7.3-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "fc371bd3e9078755f056acb221acbaed56fe4c886ee8e47af29290ef6fefa87c"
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
