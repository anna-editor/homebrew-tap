# Anna, from its signed release archives (https://github.com/anna-editor/releases).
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
      url "https://github.com/anna-editor/releases/releases/download/v1.0.0/anna-1.0.0-macos-universal.tar.gz"
      sha256 "6236be9ff435e113f574cf5381083d08f051d8d51911231d347919f9f184fbb1"
    end
    on_intel do
      url "https://github.com/anna-editor/releases/releases/download/v1.0.0/anna-1.0.0-macos-universal.tar.gz"
      sha256 "6236be9ff435e113f574cf5381083d08f051d8d51911231d347919f9f184fbb1"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/anna-editor/releases/releases/download/v1.0.0/anna-1.0.0-linux-x86_64.tar.gz"
      sha256 "e88eec91a5a818147db5068464d3896f70d45d6145bbae31a51c44236ec67f22"
    end
    on_arm do
      url "https://github.com/anna-editor/releases/releases/download/v1.0.0/anna-1.0.0-linux-aarch64.tar.gz"
      sha256 "ffecb5f8da6e945f958346a765666c0f10cd4521172ba9f15c5a8817ac4b46ae"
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
