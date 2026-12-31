cask "dsh-companion" do
  version "3.11.4"
  sha256 "a07c151459774ca091cbb1bd9fac3be0848daa6a0b9c8496cb1ba81f01ba5900"

  url "https://github.com/shadeyang/dsh-companion/releases/download/v#{version}/DSH-Companion-#{version}-arm64.zip"
  name "DSH Companion"
  desc "Live2D desktop pet client for DeepSeek Harness"
  homepage "https://github.com/shadeyang/dsh-companion"

  app "DSH Companion.app"

  depends_on macos: :ventura

  caveats <<~EOS
    需要先安装并登录 DeepSeek Harness 桌面端，本 cask 不包含 DSH。
    适用于 Apple Silicon（arm64）与 macOS 13 或更高版本。

    当前构建使用 ad-hoc 临时签名，未经 Developer ID 签名和 Apple 公证。
    首次打开可能被 macOS 拦截：确认来源可靠且校验和一致后，
    在「系统设置 → 隐私与安全性」选择「仍要打开」。

    卸载时加 --zap 会一并删除 ~/.dsh-companion 中的角色、记忆与对话记录。

    Requires the DeepSeek Harness desktop app, which is not bundled.
    Apple silicon (arm64) and macOS 13 or later.

    These builds are ad hoc signed and not notarized by Apple. Verify the
    checksum, then allow the app under System Settings → Privacy & Security →
    Open Anyway. Keep system protection enabled.
  EOS

  zap trash: [
    "~/.dsh-companion",
    "~/Library/Application Support/DSH Companion",
    "~/Library/Preferences/local.dsh-companion.pet.plist",
    "~/Library/Caches/local.dsh-companion.pet",
    "~/Library/Saved Application State/local.dsh-companion.pet.savedState",
  ]
end
