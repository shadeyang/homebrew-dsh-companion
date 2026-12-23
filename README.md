# Homebrew tap for DSH Companion

[DSH Companion](https://github.com/shadeyang/dsh-companion) 是 [DeepSeek Harness](https://www.deepseek.com/harness/) 的第三方 macOS Live2D 桌宠客户端。

本仓库只存放 Homebrew cask。cask 由 [`scripts/homebrew-cask.mjs`](https://github.com/shadeyang/dsh-companion/blob/main/scripts/homebrew-cask.mjs) 从已发布的 Release 资产生成，版本号与 SHA-256 始终与应用仓库发布的附件一致。

## 安装

```sh
brew tap shadeyang/homebrew-dsh-companion
brew trust shadeyang/dsh-companion
brew install --cask shadeyang/dsh-companion/dsh-companion
```

`brew trust` 是 Homebrew 7 及以上对第三方 tap 的要求；更早的版本没有这一步，直接安装即可。信任只针对这一个 tap。

更新：

```sh
brew update && brew upgrade --cask dsh-companion
```

卸载（`--zap` 会一并删除 `~/.dsh-companion` 中的角色、记忆与对话记录）：

```sh
brew uninstall --cask --zap dsh-companion
```

## 前置条件

- Apple Silicon（arm64），macOS 13 或更高版本
- 已安装并登录 [DeepSeek Harness 桌面端](https://deepseek.com/download/)。本 cask 不包含 DSH。

## 签名状态

自动构建使用 ad-hoc 临时签名，未经 Developer ID 签名和 Apple 公证。首次打开可能被 macOS 拦截：确认来源可靠且校验和一致后，在「系统设置 → 隐私与安全性」选择「仍要打开」。请勿关闭 Gatekeeper 或系统完整性保护。

## 自动同步

`.github/workflows/sync.yml` 每半小时检查一次应用仓库的最新 Release，有新版本时重新生成 cask 并提交。主仓库发布后也可以通过 `repository_dispatch` 立即触发。

## 相关链接

- 应用仓库：https://github.com/shadeyang/dsh-companion
- 安装说明（中文）：https://github.com/shadeyang/dsh-companion/blob/main/docs/zh-CN/install.md
- 安装说明（English）：https://github.com/shadeyang/dsh-companion/blob/main/docs/en/install.md
