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
      url "https://github.com/banjo/histori/releases/download/v0.1.3/histori_0.1.3_darwin_arm64.tar.gz"
      sha256 "7ffb41d57f17c2ae61dc4d68b2580bd30fed54ad03dee1b35dcb0320bb4ee59b"
    end
    on_intel do
      url "https://github.com/banjo/histori/releases/download/v0.1.3/histori_0.1.3_darwin_amd64.tar.gz"
      sha256 "0a50e1767146a7b09e5d6cf7940eb50074064b74a7d9240f82326488f23ac7e5"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/banjo/histori/releases/download/v0.1.3/histori_0.1.3_linux_arm64.tar.gz"
      sha256 "b1e0de0cbfba2b2e9cf2d457f1e954ed6b3c166a54ff4d61d7ecc0021d51ab74"
    end
    on_intel do
      url "https://github.com/banjo/histori/releases/download/v0.1.3/histori_0.1.3_linux_amd64.tar.gz"
      sha256 "60aa6637e2ac30b78901ec85d60d1269beccdcbb2666bdc4d2f10b1938c59747"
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
