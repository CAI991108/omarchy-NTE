# t480s-stable

Lenovo ThinkPad T480s · Omarchy stable。这是一个**薄 profile**：本仓登记公共配置选择、
包基线、换机手工项，以及 T480s 专属的 Elyms 图片素材；完整配置、机器台账与回滚记录在
私有仓 `CAI991108/Lenovo-ThinkPad-T480s-workspace`。

| 项 | 值 |
|---|---|
| 机器 | Lenovo ThinkPad T480s |
| Omarchy | stable `4.6.1-1` |
| 内核 | `linux-omarchy` `7.3.6-17` |
| 硬件 | Intel UHD Graphics 620；没有独立 GPU、没有 TPM |
| 文件系统 / 启动 | btrfs；systemd-boot |
| 会话 | greetd 0.10.3 + Hyprland 0.57.2 + Quickshell 0.3.2 |
| 输入法 | fcitx5 5.1.24；拼音引擎（不是 Rime） |
| 语音 | Superwhisper `1:1.4.1-1`（不是 voxtype） |
| 浏览器 / 编辑器 | Google Chrome；Neovim |
| 主题 / 外壳 | Elyms（Catppuccin Mocha 配色）；Clear 顶栏 + 隐藏 Dock |
| AUR（3 个） | `mihomo-bin`、`metacubexd-bin`、`pokemon-colorscripts-git` |

## 取用与边界

- **不要**把仓库顶层的四棵树整份覆盖到 T480s；那四棵树当前描述的是
  [`rog-m16-edge`](../rog-m16-edge/profile.md)。
- 配置按私有仓的 `topics/` 重建；公共迁移项、DSH、Superwhisper、外观等都记录在
  私有仓的笔记与配方里。
- 共享选择：DSH、CJK fontconfig、Clash / CUHK VPN、cliamp、lazydocker、Papercraft
  图标、外观等；其中 DSH 版本、Clash 的 DNS 修复、`shell.json`、`bindings.lua`、
  fcitx5、终端字号等与 ROG 不同，以私有仓为准。
- 包：安装清单是 [`packages.desired.txt`](packages.desired.txt) 与
  [`packages.aur.txt`](packages.aur.txt)；[`snapshot/2026-12-20/`](snapshot/2026-12-20/environment.txt)
  是抓取时的观测事实，不是安装目标。desired 清单由这次观测去掉 Omarchy stable
  x86_64 基准包得到，并去掉了 `amd-ucode`（Intel 机）与 `base` / `sudo` /
  `mkinitcpio`（引导基础）。
- 换机步骤：[`new-machine.md`](new-machine.md)。

## Elyms 主题与图片素材

本机当前主题是 `Elyms`（以 Catppuccin Mocha 配色为基础）。T480s 专属的 Elyms 资产在
[`assets/elyms/`](assets/elyms/)：主题载荷（含 7 张壁纸）、About 的彩色 logo 与绿色回退、
7 张 chibi/图标源图。它们不进入共享四棵树，也不被 ROG profile 引用；完整安装、验证和
回滚配方仍在私有仓 `topics/appearance/`。

## 本机特有、不在本仓的内容

git 身份、`.XCompose` 的真实姓名/邮箱、WakaTime key、Clash 订阅与 secret、CUHK VPN
账号、DSH 登录态、Superwhisper 配置、私有配方与机器台账。它们只存在本机或私有仓。
