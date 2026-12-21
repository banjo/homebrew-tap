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
      url "https://github.com/banjo/histori/releases/download/v0.1.5/histori_0.1.5_darwin_arm64.tar.gz"
      sha256 "2d5c750fa9ae842f66347d8f680548aa15bb190a80494f99fc3988eeaeb9caf6"
    end
    on_intel do
      url "https://github.com/banjo/histori/releases/download/v0.1.5/histori_0.1.5_darwin_amd64.tar.gz"
      sha256 "7a7bcd216c19da941b6b8ae856ae731a6490e13ceabb0b3745a1abfe7f051ebd"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/banjo/histori/releases/download/v0.1.5/histori_0.1.5_linux_arm64.tar.gz"
      sha256 "533e7d3d3148c743638d1f08a646cc9f54c362a1580aae1d08f33e51b7849f4c"
    end
    on_intel do
      url "https://github.com/banjo/histori/releases/download/v0.1.5/histori_0.1.5_linux_amd64.tar.gz"
      sha256 "e45b6daf77a5e85aca8bf63375b5a072797cf5ce1d9402dbaf23236c943957bf"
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
