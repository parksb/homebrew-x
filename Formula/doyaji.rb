class Doyaji < Formula
  version "0.1.3"
  desc "Scriptable backtesting CLI for portfolios and custom Python strategies"
  homepage "https://github.com/parksb/doyaji"
  license "MIT"

  if Hardware::CPU.arm?
    url "https://github.com/parksb/doyaji/releases/download/v#{version}/doyaji-v#{version}-arm64.tar.gz"
    sha256 "14977c04d9215cb577f6c0550d7a057d102cf7e78023472ae3fc27be853bbefa"
  else
    url "https://github.com/parksb/doyaji/releases/download/v#{version}/doyaji-v#{version}-x86_64.tar.gz"
    sha256 "5a0fe5dbb55db340947a2f9db8ececb7a69de4c73d2a8c54f8522ba7a83332b2"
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
