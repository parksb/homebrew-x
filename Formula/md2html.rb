class Md2html < Formula
  version "0.0.11"
  sha256 "63f46fa87eb4a618f067364702895fd6b2696ace009ca5768775c22c5964016c"

  url "https://github.com/parksb/md2html/releases/download/#{version}/md2html.tar.gz"
  desc "cat input.md | md2html --template github > output.html"
  homepage "https://github.com/parksb/md2html"
  license "MIT"
  depends_on "node"

  def install
    bin.install "bin/md2html"
    prefix.install "templates"
  end

  test do
    system "#{bin}/md2html", "--version"
  end
end
