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
      url "https://github.com/anna-editor/releases/releases/download/v1.1.0/anna-1.1.0-macos-universal.tar.gz"
      sha256 "06f915af29b38eba9d9729c4f17cee9fa0d46dace23ac6999071cd41714d8d85"
    end
    on_intel do
      url "https://github.com/anna-editor/releases/releases/download/v1.1.0/anna-1.1.0-macos-universal.tar.gz"
      sha256 "06f915af29b38eba9d9729c4f17cee9fa0d46dace23ac6999071cd41714d8d85"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/anna-editor/releases/releases/download/v1.1.0/anna-1.1.0-linux-x86_64.tar.gz"
      sha256 "797ce45cf47f505e030c5f1a70e6aa496094c4ef52ef3c3ca91c505744ff61af"
    end
    on_arm do
      url "https://github.com/anna-editor/releases/releases/download/v1.1.0/anna-1.1.0-linux-aarch64.tar.gz"
      sha256 "c4dc18b25f9f010ba2368a8dfb70d888176a45c5fbbc8fe1b21994ed17dedce8"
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
