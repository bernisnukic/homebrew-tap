class Airprowl < Formula
  desc "Real-time Bluetooth, WiFi and Sub-GHz wireless scanner TUI"
  homepage "https://github.com/bernisnukic/airprowl"
  url "https://github.com/bernisnukic/airprowl/archive/refs/tags/v1.1.1.tar.gz"
  sha256 "d545d7de468b05b9bd273df653db1bae2f29c69eb161b4dbe593cb6126a33912"
  license "MIT"
  head "https://github.com/bernisnukic/airprowl.git", branch: "main"

  depends_on "rust" => :build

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
