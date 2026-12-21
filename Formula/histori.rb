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
      url "https://github.com/banjo/histori/releases/download/v0.1.4/histori_0.1.4_darwin_arm64.tar.gz"
      sha256 "63e550c59f4a02164634dc9e38a080bcaf3276854150f2e0cb1ef64865481356"
    end
    on_intel do
      url "https://github.com/banjo/histori/releases/download/v0.1.4/histori_0.1.4_darwin_amd64.tar.gz"
      sha256 "5f3b8592bdb393b6447314609dfc15fdfdaaad645a305f5c7488bc364eab8bfd"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/banjo/histori/releases/download/v0.1.4/histori_0.1.4_linux_arm64.tar.gz"
      sha256 "922f13410c7347ca6a3333c4edbbd3d321cac5b2964ebd016f3738495fe6d065"
    end
    on_intel do
      url "https://github.com/banjo/histori/releases/download/v0.1.4/histori_0.1.4_linux_amd64.tar.gz"
      sha256 "2f09e1f69f9a874fd501a2d2ff9899ea31ffb133d492e7246124149c4006f9dd"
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
