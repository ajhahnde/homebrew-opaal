class Opaal < Formula
  desc "Operational programming and automation language"
  homepage "https://github.com/ajhahnde/opaal"
  url "https://github.com/ajhahnde/opaal/releases/download/v1.13.0/opaal-v1.13.0-macos-arm64.tar.gz"
  sha256 "1c4e6e172c0ec569f951aede13f569fb4855a6d990f734b683d38edb5d452e4c"
  license "MPL-2.0"

  on_macos do
    depends_on arch: :arm64
  end

  on_linux do
    on_arm do
      url "https://github.com/ajhahnde/opaal/releases/download/v1.13.0/opaal-v1.13.0-linux-arm64.tar.gz"
      sha256 "9cec98f1a905f19e3b115ec3b469a1feac97159764029eefe545b3f033b6c4e4"
    end
    on_intel do
      url "https://github.com/ajhahnde/opaal/releases/download/v1.13.0/opaal-v1.13.0-linux-x86_64.tar.gz"
      sha256 "295dc781b4bf73814ee40e7af56fb91ab0d3c20223745f1367ffa3f1b9ed8a01"
    end
  end

  def install
    bin.install "opaal", "opaal-language-server"
    pkgshare.install "LICENSE"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/opaal --version")
    assert_predicate bin/"opaal-language-server", :executable?
  end
end
