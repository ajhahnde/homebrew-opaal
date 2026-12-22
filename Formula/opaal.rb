class Opaal < Formula
  desc "Operational programming and automation language"
  homepage "https://github.com/ajhahnde/opaal"
  url "https://github.com/ajhahnde/opaal/releases/download/v1.14.0/opaal-v1.14.0-macos-arm64.tar.gz"
  sha256 "fe060481462e5fdc5d16a62fc0d383b44ecf6e52de3d8c996f40722488f88979"
  license "MPL-2.0"

  on_macos do
    depends_on arch: :arm64
  end

  on_linux do
    on_arm do
      url "https://github.com/ajhahnde/opaal/releases/download/v1.14.0/opaal-v1.14.0-linux-arm64.tar.gz"
      sha256 "cd625fbb4e753652ea1cbc3df7a8ad6d1a6a8360bba1f1b5c242d294a0ad2ff1"
    end
    on_intel do
      url "https://github.com/ajhahnde/opaal/releases/download/v1.14.0/opaal-v1.14.0-linux-x86_64.tar.gz"
      sha256 "dfe5d42feb050f4ad0c91595e28e6c9b2c4a04fa72a238dde912a3601d05a22b"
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
