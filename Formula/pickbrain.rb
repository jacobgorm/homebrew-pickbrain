class Pickbrain < Formula
  desc "Semantic search over your own Pi, Claude Code, Codex, and Slack sessions"
  homepage "https://github.com/dropbox/witchcraft"
  version "0.3.0"
  license "Apache-2.0"

  # Prebuilt, self-contained macOS binaries (Metal kernels and the ModernBERT
  # GGUF are baked in at build time; no runtime downloads). homebrew-core
  # requires building from source, so this formula lives in a tap and ships
  # the release tarballs produced by .github/workflows/build.yml.
  depends_on :macos

  on_macos do
    on_arm do
      url "https://github.com/dropbox/witchcraft/releases/download/v#{version}/pickbrain-#{version}-macos-arm64.tar.gz"
      sha256 "bf99bf6d1b59274480763b01747e205fa2e1a8e832ced3142dce28b5e0cf5644"
    end
    on_intel do
      url "https://github.com/dropbox/witchcraft/releases/download/v#{version}/pickbrain-#{version}-macos-x86_64.tar.gz"
      sha256 "71a5ba33e63686430eb74181d459ec4591e6cea4e49d93d8b196b342cf59f2dc"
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
