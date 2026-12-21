cask "lazyspace" do
  version "0.8.1"
  sha256 "225bd91ea20af37ecff9fc1de3462e7204a3fbc47478c902b87bd6919e7bf518"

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
      Open LazySpace and follow the setup guide if it asks for access.
      On macOS 27.3 or later, arrangement requires System & App Protection Override.
      This grants full control of your Mac and access to all your data.
      On macOS 27.0–27.2, turn on LazySpace in Device Control and Data Access.
      Return to LazySpace and click Start Automatic Arrangement.
      Use the menu bar's Check Windows… command to check access and window eligibility.
    EOS
  end
end
