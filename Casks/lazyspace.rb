cask "lazyspace" do
  version "0.7.0"
  sha256 "02b99d2ade924b956074a05371657e7e656ac89e8d2ec726777505ebec889431"

  url "https://github.com/mssoftjp/LazySpace/releases/download/v#{version}/LazySpace-#{version}-arm64.dmg"
  name "LazySpace"
  desc "Automatic window tiling within the existing Spaces"
  homepage "https://github.com/mssoftjp/LazySpace"

  auto_updates true
  depends_on arch: :arm64
  depends_on macos: :golden_gate

  app "LazySpace.app"
  binary "#{appdir}/LazySpace.app/Contents/Resources/bin/lazyspace"

  uninstall quit: "jp.lazyspace.app"

  zap trash: [
    "~/.config/lazyspace",
    "~/Library/Application Support/LazySpace",
    "~/Library/Caches/jp.lazyspace.app.sparkle",
    "~/Library/Preferences/jp.lazyspace.app.plist",
  ]

  caveats do
    <<~EOS
      Open LazySpace and turn it on in System Settings > Privacy & Security >
      Device Control and Data Access.
      Use the menu bar's Check Windows… command to check access and window eligibility.
    EOS
  end
end
