class Railtest < Formula
  desc "Simulate train seat allocation and concurrent bookings in the terminal"
  homepage "https://github.com/hiroekiliku-hash/railtest"
  url "https://github.com/hiroekiliku-hash/railtest/releases/download/v1.2.0/railtest-1.2.0-macos-universal.tar.gz"
  version "1.2.0"
  sha256 "7e91d588b6629ce1f77ee0996c75675dffd7e6a35277c7dd725ec8842ae8eb35"

  depends_on macos: :monterey

  def install
    bin.install "railtest"
  end

  test do
    assert_match "1.2.0", shell_output("#{bin}/railtest --version")
    assert_match "乘客2/1号座", pipe_output("#{bin}/railtest", "/sample\n0922\n\eq", 0)
    assert_match "G01", shell_output("#{bin}/railtest --demo")
    assert_match "oversold=0", shell_output("#{bin}/railtest --segments")
  end
end
