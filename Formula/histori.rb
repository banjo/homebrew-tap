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
      url "https://github.com/banjo/histori/releases/download/v0.1.6/histori_0.1.6_darwin_arm64.tar.gz"
      sha256 "27269c52a194d493f839f8520a5906457b6bd13620c17d3a5e54efa7d7a28e07"
    end
    on_intel do
      url "https://github.com/banjo/histori/releases/download/v0.1.6/histori_0.1.6_darwin_amd64.tar.gz"
      sha256 "2ef553083b84bf932f98fe9ae37313a4bf98fee29525c03445a9998ffdccdfe9"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/banjo/histori/releases/download/v0.1.6/histori_0.1.6_linux_arm64.tar.gz"
      sha256 "818a7a2805c7bb7fee4529030678215f42bf07ced0c0388e59d0dfbab9aab660"
    end
    on_intel do
      url "https://github.com/banjo/histori/releases/download/v0.1.6/histori_0.1.6_linux_amd64.tar.gz"
      sha256 "3fcd56a284d2258e0a7e1cfa9969b88e923aa51682df84b0dca283598cdcf914"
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
