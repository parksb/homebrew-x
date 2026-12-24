class Doyaji < Formula
  version "0.1.2"
  desc "Scriptable backtesting CLI for portfolios and custom Python strategies"
  homepage "https://github.com/parksb/doyaji"
  license "MIT"

  if Hardware::CPU.arm?
    url "https://github.com/parksb/doyaji/releases/download/v#{version}/doyaji-v#{version}-arm64.tar.gz"
    sha256 "3fa5f7ee534d0595154106fdc0cf3945fbbefdb60f500c4519a72a7d41fb3f9d"
  else
    url "https://github.com/parksb/doyaji/releases/download/v#{version}/doyaji-v#{version}-x86_64.tar.gz"
    sha256 "c5e39eeb77081ad655f5394901488e97170f0023f875df9a4e26ed77c5f10d44"
  end

  depends_on "python@3.13"
  depends_on "uv"

  def install
    venv = libexec/"venv"
    system Formula["uv"].opt_bin/"uv", "venv",
           "--python", Formula["python@3.13"].opt_bin/"python3.13",
           venv
    system Formula["uv"].opt_bin/"uv", "pip", "install",
           "--python", venv/"bin/python",
           "--offline", "--no-index",
           "--find-links", buildpath/"wheels",
           "doyaji-cli[charts]==#{version}"
    bin.install_symlink venv/"bin/doyaji"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/doyaji --version")
    assert_match "weights", shell_output("#{bin}/doyaji schema portfolio")
  end
end
