class Opaal < Formula
  desc "Operational programming and automation language"
  homepage "https://github.com/ajhahnde/opaal"
  url "https://github.com/ajhahnde/opaal/releases/download/v1.12.0/opaal-v1.12.0-macos-arm64.tar.gz"
  sha256 "04ca25c32cebb7610592692b762aa5a658aab7b97a4e56fbc0825f4627b28c29"
  license "MPL-2.0"

  on_macos do
    depends_on arch: :arm64
  end

  on_linux do
    on_arm do
      url "https://github.com/ajhahnde/opaal/releases/download/v1.12.0/opaal-v1.12.0-linux-arm64.tar.gz"
      sha256 "1f8bc60eb10c759f16e771e58f23fcd3041be5ba4dffe0f4d5cf80a72c50dba5"
    end
    on_intel do
      url "https://github.com/ajhahnde/opaal/releases/download/v1.12.0/opaal-v1.12.0-linux-x86_64.tar.gz"
      sha256 "7b0ae0b97af2453329af6326f001326dc408c21e1af4c75f06255c3a93a19cad"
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
