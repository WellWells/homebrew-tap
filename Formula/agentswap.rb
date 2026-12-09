class Agentswap < Formula
  desc "Switch between multiple accounts of AI coding agents"
  homepage "https://github.com/WellWells/agentswap"
  version "1.3.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/WellWells/agentswap/releases/download/v1.3.0/agentswap_darwin_arm64.tar.gz"
      sha256 "cd3883823cd6b86f691ed1a497466cb564bd7fb29b1afc8824602b34cbcd1db9"
    end

    on_intel do
      url "https://github.com/WellWells/agentswap/releases/download/v1.3.0/agentswap_darwin_amd64.tar.gz"
      sha256 "50a4ece1d441f5c9fd989ebb26cf39c22f5b7a65f9d03ce5a021e76cc8d89a5d"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/WellWells/agentswap/releases/download/v1.3.0/agentswap_linux_arm64.tar.gz"
      sha256 "bdda539faf1bd476279d0d372389a8e9da6717810ab6aaac8839ac29e605a55f"
    end

    on_intel do
      url "https://github.com/WellWells/agentswap/releases/download/v1.3.0/agentswap_linux_amd64.tar.gz"
      sha256 "89644e93622f109407b878d1888276e6c1fa449c265c137c87dc4d537afda026"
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
