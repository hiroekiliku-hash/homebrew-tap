class Railtest < Formula
  desc "Simulate train seat allocation and concurrent bookings in the terminal"
  homepage "https://github.com/hiroekiliku-hash/railtest"
  url "https://github.com/hiroekiliku-hash/railtest/releases/download/v1.1.0/railtest-1.1.0-macos-universal.tar.gz"
  version "1.1.0"
  sha256 "34df726739ff8c2234ce802f1ed89884fd4eac6e538d6af5aa7b7d37f8f037fb"

  depends_on macos: :monterey

  def install
    bin.install "railtest"
  end

  test do
    assert_match "1.1.0", shell_output("#{bin}/railtest --version")
    assert_match "乘客2/1号座", pipe_output("#{bin}/railtest", "/sample\n0922\nq", 0)
    assert_match "G01", shell_output("#{bin}/railtest --demo")
    assert_match "oversold=0", shell_output("#{bin}/railtest --segments")
  end
end
