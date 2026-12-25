class Railtest < Formula
  desc "Simulate train seat allocation and concurrent bookings in the terminal"
  homepage "https://github.com/hiroekiliku-hash/railtest"
  url "https://github.com/hiroekiliku-hash/railtest/releases/download/v1.0.0/railtest-1.0.0-macos-universal.tar.gz"
  version "1.0.0"
  sha256 "c1eab17e0ffc1c6fa48f0d376d5043932ca44f6ded485159bec922bbc6723b6c"

  depends_on macos: :monterey

  def install
    bin.install "railtest"
  end

  test do
    assert_match "G01", shell_output("#{bin}/railtest --demo")
    assert_match "oversold=0", shell_output("#{bin}/railtest --segments")
  end
end
