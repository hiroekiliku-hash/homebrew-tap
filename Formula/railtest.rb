class Railtest < Formula
  desc "Simulate train seat allocation and concurrent bookings in the terminal"
  homepage "https://github.com/hiroekiliku-hash/railtest"
  url "https://github.com/hiroekiliku-hash/railtest/releases/download/v1.3.0/railtest-1.3.0-macos-universal.tar.gz"
  version "1.3.0"
  sha256 "07b3139977ef99f2c6e341300e26664a1482b52fa6b4f532c20df7313d3b7c6d"

  depends_on macos: :monterey

  def install
    bin.install "railtest"
  end

  test do
    assert_match "1.3.0", shell_output("#{bin}/railtest --version")
    assert_match "乘客2/1号座", pipe_output("#{bin}/railtest", "/sample\n0922\n\eq", 0)
    assert_match "成功 1152 人", pipe_output("#{bin}/railtest", "/full 4\n\e\eq", 0)
    assert_match "G01", shell_output("#{bin}/railtest --demo")
    assert_match "oversold=0", shell_output("#{bin}/railtest --segments")
  end
end
