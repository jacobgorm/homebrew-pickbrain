class Pickbrain < Formula
  desc "Semantic search over your own Pi, Claude Code, Codex, and Slack sessions"
  homepage "https://github.com/dropbox/witchcraft"
  version "0.3.2"
  license "Apache-2.0"

  # Prebuilt, self-contained macOS binaries (Metal kernels and the ModernBERT
  # GGUF are baked in at build time; no runtime downloads). homebrew-core
  # requires building from source, so this formula lives in a tap and ships
  # the release tarballs produced by .github/workflows/build.yml.
  depends_on :macos

  on_macos do
    on_arm do
      url "https://github.com/dropbox/witchcraft/releases/download/v#{version}/pickbrain-#{version}-macos-arm64.tar.gz"
      sha256 "77504455652efcf1afa4c6f31facf5c74eb754dc7eda3f6c9e2cd57c425127fc"
    end
    on_intel do
      url "https://github.com/dropbox/witchcraft/releases/download/v#{version}/pickbrain-#{version}-macos-x86_64.tar.gz"
      sha256 "238b61017a209a529cc7d745e3b7cf50b22d98e1c9929524ed94fc0d2b9bc289"
    end
  end

  def install
    bin.install "pickbrain"
  end

  def caveats
    <<~EOS
      Databases are stored in ~/.pickbrain (override with PICKBRAIN_DIR).
    EOS
  end

  test do
    output = shell_output("#{bin}/pickbrain --version")
    assert_match "pickbrain #{version}", output
  end
end
