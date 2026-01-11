cask "collie" do
  version "0.2.0"
  sha256 "56b355367f04d460ee64c60258437ed8a1370c56b4482e2855083252f3446bb1"

  url "https://github.com/parksb/collie/releases/download/v#{version}/Collie_aarch64.app.tar.gz"
  name "Collie"
  desc "A minimal RSS reader just for you"
  homepage "https://github.com/parksb/collie/"

  app "Collie.app"
end
