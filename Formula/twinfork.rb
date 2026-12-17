class Twinfork < Formula
  desc "Branch, compare and replay local test environments"
  homepage "https://github.com/uniqueopensource/TwinFork"
  version "0.1.0"
  license "MIT"
  revision 1

  depends_on "openssl@3"

  on_macos do
    on_arm do
      url "https://github.com/uniqueopensource/TwinFork/releases/download/v0.1.0/TwinFork-0.1.0-darwin-arm64.tar.gz"
      sha256 "5bf885814fb5e738d8ceb362d4e6cd7fcd2c50533cbb10bd488d2442adec80a8"
    end
    on_intel do
      url "https://github.com/uniqueopensource/TwinFork/releases/download/v0.1.0/TwinFork-0.1.0-darwin-x64.tar.gz"
      sha256 "68e359927690533d130a36ff225a5626dda9dfc4c4da1f4fdd7308785e8f0251"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/uniqueopensource/TwinFork/releases/download/v0.1.0/TwinFork-0.1.0-linux-arm64.tar.gz"
      sha256 "0d2b9a5f2cb1ca865b14b786e6875cbf784ffb43ce04093a3427459b7ff5eeac"
    end
    on_intel do
      url "https://github.com/uniqueopensource/TwinFork/releases/download/v0.1.0/TwinFork-0.1.0-linux-x64.tar.gz"
      sha256 "ba2b9ca97f89d4a80c768e59d80ec267e505ada2c90cb7e77a44c6ecae807f6f"
    end
  end

  def install
    bin.install "twinfork"
    pkgshare.install "docs", "examples", "schemas"
  end

  test do
    cp_r (pkgshare/"examples/shop").children, testpath
    system bin/"twinfork", "init"
    system bin/"twinfork", "up", "--offline"
    system bin/"twinfork", "fork", "checkout", "--offline"
    assert_match "PASS", shell_output("#{bin}/twinfork verify checkout")
  end
end
