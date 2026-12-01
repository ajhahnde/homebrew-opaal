class Opaal < Formula
  desc "Operational programming and automation language"
  homepage "https://github.com/ajhahnde/opaal"
  url "https://github.com/ajhahnde/opaal/releases/download/v1.11.0/opaal-v1.11.0-macos-arm64.tar.gz"
  sha256 "206bae7fa1e059490a1070abc8b3e02e60406b19f9fe44709e102406fa4c9237"
  license "MPL-2.0"

  on_macos do
    depends_on arch: :arm64
  end

  on_linux do
    on_arm do
      url "https://github.com/ajhahnde/opaal/releases/download/v1.11.0/opaal-v1.11.0-linux-arm64.tar.gz"
      sha256 "5292559aa50a8a7577841daa4a4d44b302fee4aa81510c95e90d7262460d674d"
    end
    on_intel do
      url "https://github.com/ajhahnde/opaal/releases/download/v1.11.0/opaal-v1.11.0-linux-x86_64.tar.gz"
      sha256 "9f3a3ed835f86f1cd1125b1410a908b923e117d5a7d7758886d9d192fe84e318"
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
