class Histori < Formula
  desc "Search and sync your AI agent session history, end-to-end encrypted"
  homepage "https://github.com/banjo/histori"
  license "MIT"

  livecheck do
    url :stable
    strategy :github_latest
  end

  on_macos do
    on_arm do
      url "https://github.com/banjo/histori/releases/download/v0.1.1/histori_0.1.1_darwin_arm64.tar.gz"
      sha256 "5556290d02841ab641caa0361148cf3c3b859f31bb9adec010d5a0b680b57f76"
    end
    on_intel do
      url "https://github.com/banjo/histori/releases/download/v0.1.1/histori_0.1.1_darwin_amd64.tar.gz"
      sha256 "2c4ddf5a702773a2606f446bd972c7a0ac89b28416d932697855b8156262bb97"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/banjo/histori/releases/download/v0.1.1/histori_0.1.1_linux_arm64.tar.gz"
      sha256 "9fb484a4f00370ae3ef863915f52a7cc55e03cd4e4865f4f53cd36a25d203d30"
    end
    on_intel do
      url "https://github.com/banjo/histori/releases/download/v0.1.1/histori_0.1.1_linux_amd64.tar.gz"
      sha256 "0d223d093adacd84f14a849ed907e8c44a72e3156010d9def4fb97ce5b4add7e"
    end
  end

  def install
    bin.install "histori"
    generate_completions_from_executable(bin/"histori", shell_parameter_format: :cobra)
  end

  def caveats
    <<~EOS
      Run the watcher in the background with histori's own service
      (systemd user unit / LaunchAgent), not `brew services`:
        histori service install
      After `brew upgrade histori`, restart it:
        histori service restart
    EOS
  end

  test do
    assert_match "histori v#{version} (", shell_output("#{bin}/histori version")
  end
end
