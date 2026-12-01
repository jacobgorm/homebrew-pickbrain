class Pickbrain < Formula
  desc "Semantic search over your own Pi, Claude Code, Codex, and Slack sessions"
  homepage "https://github.com/dropbox/witchcraft"
  version "0.2.2"
  license "Apache-2.0"

  # Prebuilt, self-contained macOS binaries (Metal kernels and the ModernBERT
  # GGUF are baked in at build time; no runtime downloads). homebrew-core
  # requires building from source, so this formula lives in a tap and ships
  # the release tarballs produced by .github/workflows/build.yml.
  depends_on :macos

  on_macos do
    on_arm do
      url "https://github.com/dropbox/witchcraft/releases/download/v#{version}/pickbrain-#{version}-macos-arm64.tar.gz"
      sha256 "716714b78fa5d3d31fe2c48ea374ec6f41db220b97f74fffbb48ff0ac50ca1cd"
    end
    on_intel do
      url "https://github.com/dropbox/witchcraft/releases/download/v#{version}/pickbrain-#{version}-macos-x86_64.tar.gz"
      sha256 "101428bb9bf8dde04b7181d3ded260abe8caae355c17af06da0526658076ae58"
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
