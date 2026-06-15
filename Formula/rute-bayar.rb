class RuteBayar < Formula
  desc "Payment router CLI and webhook daemon for Indonesian payment gateways"
  homepage "https://github.com/pendig/rute-bayar"
  version "0.1.10"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/pendig/rute-bayar/releases/download/v\#{version}/rutebayar-darwin-arm64"
      sha256 "83876d8b413fcd2ab224f99f2dcbb30f134b14964ad84b127cd99d3e0a377642"
    else
      url "https://github.com/pendig/rute-bayar/releases/download/v\#{version}/rutebayar-darwin-amd64"
      sha256 "5e65ffea50630e1a2c632f86394c72ceeafae161b6b7cd32009c9181cf756d85"
    end
  end

  on_linux do
    if Hardware::CPU.arm? && Hardware::CPU.is_64_bit?
      url "https://github.com/pendig/rute-bayar/releases/download/v\#{version}/rutebayar-linux-arm64"
      sha256 "ab97666d3642f1372de2ff637aeefc34dd2169be14ae860ca6056e8a156e1eac"
    else
      url "https://github.com/pendig/rute-bayar/releases/download/v\#{version}/rutebayar-linux-amd64"
      sha256 "3117a6762740d986ee46079a1257f87b7270a930c09477fc2f702e8e7c46c51a"
    end
  end

  def install
    bin.install Dir["rutebayar-*"].first => "rutebayar"
  end

  test do
    system bin/"rutebayar", "version"
  end
end
