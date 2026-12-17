class Twinfork < Formula
  desc "Branch, compare and replay local test environments"
  homepage "https://github.com/uniqueopensource/TwinFork"
  url "https://github.com/uniqueopensource/TwinFork.git",
      revision: "c118d7c808e1251712a59576b167f19178bfad20"
  version "0.1.0"
  license "MIT"

  depends_on "pkgconf" => :build
  depends_on "rust" => :build
  depends_on "openssl@3"

  def install
    ENV["OPENSSL_DIR"] = Formula["openssl@3"].opt_prefix
    system "cargo", "install", *std_cargo_args(path: "crates/twinfork-cli")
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
