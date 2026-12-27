# Anna, from its release archives (https://github.com/anna-editor/releases).
# Homebrew checks each against its SHA-256 below, not the release's signature.
# Written by tools/formula.sh from anna's contrib/homebrew/anna.rb.in for
# each release: edits here go with the next one.
class Anna < Formula
  desc "Terminal text editor with the keys you already know"
  homepage "https://github.com/anna-editor/releases"
  license :cannot_represent # the Anna License: free to use, binaries only

  # One universal archive for both Macs; Homebrew allows a url only inside
  # on_arm or on_intel. The version comes from the archives' names.
  on_macos do
    on_arm do
      url "https://github.com/anna-editor/releases/releases/download/v1.0.1/anna-1.0.1-macos-universal.tar.gz"
      sha256 "e9c0069c743b79fbc71c7a1bc73d2b894c279a14395c125ab99e9d3947ca5045"
    end
    on_intel do
      url "https://github.com/anna-editor/releases/releases/download/v1.0.1/anna-1.0.1-macos-universal.tar.gz"
      sha256 "e9c0069c743b79fbc71c7a1bc73d2b894c279a14395c125ab99e9d3947ca5045"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/anna-editor/releases/releases/download/v1.0.1/anna-1.0.1-linux-x86_64.tar.gz"
      sha256 "fc1570048df0bd7218306ab04adb4b22080d647dd5bdaa16ee0687cd83337e04"
    end
    on_arm do
      url "https://github.com/anna-editor/releases/releases/download/v1.0.1/anna-1.0.1-linux-aarch64.tar.gz"
      sha256 "11273331665829ea36cdf46e030878332ac0033a712d063ecdad07e12de8bd45"
    end
  end

  def install
    bin.install "bin/anna"
    man1.install "share/man/man1/anna.1"
    zsh_completion.install "share/zsh/site-functions/_anna"
    doc.install "README.md", "SECURITY.md", "CHANGELOG.md", "docs"
    prefix.install "LICENSE", "THIRD_PARTY_LICENSES"
  end

  test do
    assert_match "anna #{version} (", shell_output("#{bin}/anna --version")
  end
end
