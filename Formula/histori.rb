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
      url "https://github.com/banjo/histori/releases/download/v0.1.2/histori_0.1.2_darwin_arm64.tar.gz"
      sha256 "a2c14dccf937aad4c8f1b38f858c3ff03afaed560161f0c436700746a349840d"
    end
    on_intel do
      url "https://github.com/banjo/histori/releases/download/v0.1.2/histori_0.1.2_darwin_amd64.tar.gz"
      sha256 "7fb0bcba53d737d0a6aa9cfd0a3a2b8cce972ac7e8396cb896d5da4545dc4a5e"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/banjo/histori/releases/download/v0.1.2/histori_0.1.2_linux_arm64.tar.gz"
      sha256 "222a758414105cb48a25e5338e5a93fe460721780ffc698ee8c7a1d82c3e4f99"
    end
    on_intel do
      url "https://github.com/banjo/histori/releases/download/v0.1.2/histori_0.1.2_linux_amd64.tar.gz"
      sha256 "86fc36d8cdf4360df49e593eea9081bbcd9384e8dde7fdde9aca6cf5d8d4c9db"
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
