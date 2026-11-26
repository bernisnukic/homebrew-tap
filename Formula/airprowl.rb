class Airprowl < Formula
  desc "Real-time Bluetooth, WiFi and Sub-GHz wireless scanner TUI"
  homepage "https://github.com/bernisnukic/airprowl"
  url "https://github.com/bernisnukic/airprowl/archive/refs/tags/v1.1.0.tar.gz"
  sha256 "4df3d5e49d137040d4ff413e03105f89bdebc302480cd48ff2d3b42f4b715806"
  license "MIT"
  head "https://github.com/bernisnukic/airprowl.git", branch: "main"

  depends_on "rust" => :build

  on_linux do
    depends_on "pkgconf" => :build
    depends_on "dbus"
    depends_on "libusb"
  end

  def install
    system "cargo", "install", *std_cargo_args
  end

  def caveats
    on_macos do
      <<~EOS
        On first launch macOS asks whether airprowl may use Bluetooth; allow it.
        macOS hides nearby WiFi network names and offers no monitor mode, so the
        WiFi tab lists channels and signal only. See the README for details.
      EOS
    end
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/airprowl --version")
  end
end
