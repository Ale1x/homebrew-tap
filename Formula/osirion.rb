class Osirion < Formula
  desc "Query the Osirion Fortnite API from terminals and AI agents"
  homepage "https://github.com/Ale1x/osirion-cli"
  version "0.2.0"

  on_macos do
    on_arm do
      url "https://github.com/Ale1x/osirion-cli/releases/download/v#{version}/osirion_#{version}_darwin_arm64.tar.gz"
      sha256 "3d67d5caedf782cabc527c948e4b3411a1ebd497ad85dbaad75a6a0adbdc3b5b"
    end
    on_intel do
      url "https://github.com/Ale1x/osirion-cli/releases/download/v#{version}/osirion_#{version}_darwin_amd64.tar.gz"
      sha256 "ad932002d656a73e825200b8a8a4116d51e6fd184db4ff2159a8b11e00305043"
    end
  end

  depends_on :macos

  def install
    bin.install "osirion"
  end

  test do
    assert_match "osirion version #{version}", shell_output("#{bin}/osirion --version")
    assert_match "https://fnapi.osirion.gg/v1/news", shell_output("#{bin}/osirion get news --dry-run --json")
  end
end
