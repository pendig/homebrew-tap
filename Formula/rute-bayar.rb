class RuteBayar < Formula
  desc "Payment router CLI and webhook daemon for Indonesian payment gateways"
  homepage "https://github.com/pendig/rute-bayar"
  version "0.1.7"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/pendig/rute-bayar/releases/download/v\#{version}/rutebayar-darwin-arm64"
      sha256 "02a2081189920a16aaeb60fafaa71a6b6cab8ce393dd9e2a979e04eebb311e54"
    else
      url "https://github.com/pendig/rute-bayar/releases/download/v\#{version}/rutebayar-darwin-amd64"
      sha256 "9d6082b4f53996cedf46a714eebdf3ce198cf7803fa39aa948d0552887baea8c"
    end
  end

  on_linux do
    if Hardware::CPU.arm? && Hardware::CPU.is_64_bit?
      url "https://github.com/pendig/rute-bayar/releases/download/v\#{version}/rutebayar-linux-arm64"
      sha256 "dc223ed710dc1529969c0c4b200a388d78b06fa94270b75bd6ff33ec6537ce34"
    else
      url "https://github.com/pendig/rute-bayar/releases/download/v\#{version}/rutebayar-linux-amd64"
      sha256 "55d72a06271e0250b48d80cbc4ad450b7c2940c937c931f053780307760cecb2"
    end
  end

  def install
    bin.install Dir["rutebayar-*"].first => "rutebayar"
  end

  test do
    system bin/"rutebayar", "version"
  end
end
