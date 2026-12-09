class Agentswap < Formula
  desc "Switch between multiple accounts of AI coding agents"
  homepage "https://github.com/WellWells/agentswap"
  version "1.3.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/WellWells/agentswap/releases/download/v1.3.0/agentswap_darwin_arm64.tar.gz"
      sha256 "1f1622903f78921f0db3fed723e00deacf2fd519a685b3f110bc832709488831"
    end

    on_intel do
      url "https://github.com/WellWells/agentswap/releases/download/v1.3.0/agentswap_darwin_amd64.tar.gz"
      sha256 "c3d8dc0650e41e0c607a39083428ad2c4565c35c6ddf256c0a9ecbabc170f71f"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/WellWells/agentswap/releases/download/v1.3.0/agentswap_linux_arm64.tar.gz"
      sha256 "bc0e7278bc66cb5b1b97a00281390c2c3a35487899c6b8cfa0a3d8c3840a916e"
    end

    on_intel do
      url "https://github.com/WellWells/agentswap/releases/download/v1.3.0/agentswap_linux_amd64.tar.gz"
      sha256 "bf2e3b95468894dc04ce43bcb1c6951844c7460dc677c226b30080a45f0a7497"
    end
  end

  def install
    bin.install "agentswap"
    system bin/"agentswap", "link"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/agentswap version")
  end
end
