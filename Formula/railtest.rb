class Railtest < Formula
  desc "Simulate train seat allocation and concurrent bookings in the terminal"
  homepage "https://github.com/hiroekiliku-hash/railtest"
  url "https://github.com/hiroekiliku-hash/railtest/releases/download/v1.4.0/railtest-1.4.0-macos-universal.tar.gz"
  version "1.4.0"
  sha256 "eacba11067061f75a5ac660bb3449154e8dbfe595475e9041abf1b3b02a17ce8"

  depends_on macos: :monterey

  def install
    bin.install "railtest"
  end

  test do
    ENV["RAILTEST_DATA_DIR"] = (testpath/"session").to_s
    assert_match "1.4.0", shell_output("#{bin}/railtest --version")
    assert_match "乘客2/1号座", pipe_output("#{bin}/railtest", "/sample\n0922\n\eq", 0)
    ENV["RAILTEST_DATA_DIR"] = (testpath/"race").to_s
    assert_match "成功 1152 人", pipe_output("#{bin}/railtest", "/full 4\n\e\eq", 0)
    assert_match "已售座位 1152/1152", pipe_output("#{bin}/railtest", "/state\n\eq", 0)
    assert_match "G01", shell_output("#{bin}/railtest --demo")
    assert_match "oversold=0", shell_output("#{bin}/railtest --segments")
  end
end
