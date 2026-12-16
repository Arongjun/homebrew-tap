cask "vibepaw" do
  arch arm: "aarch64", intel: "x64"

  version "1.9.7"
  sha256 arm:   "47414f43fe025e396e6830c652d57099a4cb0802b0db29e158aceb9934087243",
         intel: "bf9c86d3e3fed3f91b6eeaaf622de6b2432b279161fcd26ba51ed301cf1477ec"

  url "https://github.com/Arongjun/VibePaw/releases/download/v#{version}/VibePaw_#{version}_#{arch}.dmg",
      verified: "github.com/Arongjun/VibePaw/"
  name "VibePaw"
  desc "3D desktop pets, animated cursors and local AI task notifications"
  homepage "https://vibepaw.app/"

  auto_updates true
  depends_on macos: ">= :catalina"

  app "VibePaw.app"

  postflight do
    bundle = "#{appdir}/VibePaw.app"
    system_command "/usr/bin/codesign",
                   args: ["--verify", "--deep", "--strict", "-R", '=identifier "com.arong.vibepaw"', bundle]
    attrs = system_command "/usr/bin/xattr", args: [bundle]
    if attrs.stdout.lines.map(&:strip).include?("com.apple.quarantine")
      system_command "/usr/bin/xattr", args: ["-d", "com.apple.quarantine", bundle]
    end
  end

  caveats <<~EOS
    VibePaw uses an ad hoc signature, not Apple notarization.
    This cask clears only the verified app bundle's quarantine attribute.
    如需全局键鼠互动，请在「系统设置 → 隐私与安全性 → 输入监控」中允许 VibePaw。
  EOS
end
