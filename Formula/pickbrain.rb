class Pickbrain < Formula
  desc "Semantic search over your own Pi, Claude Code, Codex, and Slack sessions"
  homepage "https://github.com/dropbox/witchcraft"
  version "0.3.1"
  license "Apache-2.0"

  # Prebuilt, self-contained macOS binaries (Metal kernels and the ModernBERT
  # GGUF are baked in at build time; no runtime downloads). homebrew-core
  # requires building from source, so this formula lives in a tap and ships
  # the release tarballs produced by .github/workflows/build.yml.
  depends_on :macos

  on_macos do
    on_arm do
      url "https://github.com/dropbox/witchcraft/releases/download/v#{version}/pickbrain-#{version}-macos-arm64.tar.gz"
      sha256 "178376a8f29f1081461e10e0d34959e0721138d981fd63e33b03853d9b772c7b"
    end
    on_intel do
      url "https://github.com/dropbox/witchcraft/releases/download/v#{version}/pickbrain-#{version}-macos-x86_64.tar.gz"
      sha256 "fe128bb6eb5f71231a5f1bcb4a777adbceae0fc99ea289e72b5d128c0e35c624"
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
