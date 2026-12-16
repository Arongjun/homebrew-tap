# VibePaw · Homebrew Tap

[VibePaw](https://github.com/Arongjun/VibePaw) 项目维护的 macOS 安装源，支持 Apple 芯片和 Intel。安装前请确认已安装 [Homebrew](https://brew.sh/)。这是项目自有的第三方 tap，不是 Homebrew 官方仓库。

## 安装

```sh
brew install --cask arongjun/tap/vibepaw
```

使用完整名称只信任这一项，无需单独执行 `brew tap`。如果已有手动安装的 VibePaw，继续使用原来的版本即可，无需重复安装或强制覆盖。

**安装前请知悉：** 当前 Mac 版使用临时签名，未经 Apple 公证。Homebrew 按芯片下载 [GitHub 发布的 DMG](https://github.com/Arongjun/VibePaw/releases/latest) 并核对 SHA-256。[此安装配方](Casks/vibepaw.rb) 检查应用签名完整性和标识符后，仅移除目标 VibePaw.app 的隔离属性。此步骤不能证明开发者身份；只在你信任本项目时安装。

安装完成后从「应用程序」启动 VibePaw。需要全局键鼠互动时，再按提示开启「系统设置 → 隐私与安全性 → 输入监控」。

## 管理

- 查看：`brew info --cask arongjun/tap/vibepaw`
- 更新：可用应用内更新。若希望通过 Homebrew 更新，先执行 `brew update`，再执行 `brew upgrade --cask --greedy arongjun/tap/vibepaw`。
- 卸载：退出应用后执行 `brew uninstall --cask arongjun/tap/vibepaw`。不会主动清除个人配置。

[使用与排障](https://github.com/Arongjun/VibePaw/blob/main/guides/usage.md) · [反馈问题](https://github.com/Arongjun/VibePaw/issues/new/choose) · [Tap trust](https://docs.brew.sh/Tap-Trust)
