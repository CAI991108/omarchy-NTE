# ThinkPad T480s（stable）新机器清单

这是 `profiles/t480s-stable` 的换机清单（profile 声明见 [profile.md](profile.md)）。它是
**薄 profile**：本仓只登记公共选择、包基线和手工项；完整配置、机器台账与回滚记录在私有仓
`CAI991108/Lenovo-ThinkPad-T480s-workspace`，本仓不复制整棵 T480s 配置。

基线（2026-12-20 抓取，stable）：ThinkPad T480s · Omarchy stable `4.6.1-1` ·
`linux-omarchy` `7.3.6-17` · Intel UHD Graphics 620 · btrfs + systemd-boot · greetd +
Hyprland 0.57.2 + Quickshell 0.3.2 · fcitx5 5.1.24 + 拼音 · Superwhisper · Catppuccin · foot。

数据来源：[`environment.txt`](snapshot/2026-12-20/environment.txt)、
[`pacman-explicit.txt`](snapshot/2026-12-20/pacman-explicit.txt)、
[`aur-explicit.txt`](snapshot/2026-12-20/aur-explicit.txt)、
[`enabled-services.txt`](snapshot/2026-12-20/enabled-services.txt)。这些是观测事实，不是安装清单。

## 1. 先决条件

1. **装 Omarchy 4.x stable**（快照是 `4.6.1-1`）。不要把 ROG profile 的 edge 包或
   `omarchy-dev`、`omarchy-settings-dev` 带过来。
2. **文件系统与启动**：这台是 btrfs + systemd-boot；不是 ROG 的 limine + snapper 组合。
3. **硬件**：Intel 核显、没有独立 GPU、没有 TPM。不要装 NVIDIA 包、`ssh-tpm-agent`
   或依赖 TPM 的 SSH 配置。
4. **会话**：greetd + omarchy-splash + Hyprland + Quickshell；图形会话走 UWSM。

## 2. 软件

```bash
sudo pacman -S --needed - < profiles/t480s-stable/packages.desired.txt
omarchy pkg aur add $(< profiles/t480s-stable/packages.aur.txt)
```

- `packages.desired.txt` 是在 stable 基准之上、面向 T480s 的**期望加装**清单；
  `packages.aur.txt` 是 3 个 AUR 包。新机器需要什么就删什么。
- 4.6.1 的 stable 基准已经提供 Google Chrome 和 Superwhisper；不要因为 ROG 用
  Chromium / voxtype 就跟着换。T480s 这台没有 VS Code，也不需要 55 个扩展。
- fcitx5 用拼音引擎，不是 Rime；不要装 `fcitx5-rime`，除非你决定换。
- DSH 是 mise 用户级的 `0.3.0-rc.1`，不是系统包 `deepseek-dsh`；`~/.config/mise/config.toml`
  和 DSH profile 由私有仓提供。

## 3. 配置

**不要**把本仓顶层的 `config/`、`dsh/`、`bin/`、`home/` 整份覆盖到 T480s。那四棵树当前描述的是
[`rog-m16-edge`](../rog-m16-edge/profile.md)，会覆盖 T480s 的 Rime、voxtype、Hyprland
键位、`shell.json`、DSH 版本等选择。

T480s 的完整配置按私有仓重建，至少包括这些主题：

- `topics/omarchy-nte/`：从 omarchy-NTE 选择的公共迁移项；
- `topics/dsh/`、`topics/git/`、`topics/superwhisper/`、`topics/appearance/`、
  `topics/clash-vpn/`、`topics/cuhk-vpn/`、`topics/cliamp/`、`topics/lazydocker/`、
  `topics/office/`、`topics/fontconfig/`、`topics/shell/` 等；
- 其余本机专属配方与台账以私有仓为准。

T480s 专属的 Elyms 主题、7 张壁纸、About 图标与 chibi 源图已放在
[`assets/elyms/`](assets/elyms/)；它们不进入 ROG 四棵树。主题的完整安装、验证和回滚配方
仍在私有仓。

选用的公共能力包括 DSH、CJK fontconfig、Clash / CUHK VPN、cliamp、lazydocker、Papercraft
图标与外观；它们的具体文件与版本以私有仓为准。T480s 的明确取舍：

- Chrome（不是 Chromium）、Neovim、Superwhisper（不是 voxtype）；
- fcitx5 拼音（不是 Rime）；
- Clear 顶栏 + 隐藏 Dock；
- DSH 用 mise 用户级（不是 `/usr/bin/dsh`）；
- 不需要 hyprmoncfg、NVIDIA、TPM SSH、Rime 词库或 edge 包。

## 4. 手工项

这些不进入公开 profile：

- git 身份、`gh auth login`；`home/.XCompose` 里的真实姓名/邮箱；
- DSH 登录态、provider、WakaTime key；
- Superwhisper 的模型/偏好；
- Clash 订阅与 secret、`/etc/systemd/system/mihomo.service`（私有仓配方）、CUHK VPN 账号；
- T480s 私有仓的 `scripts/machine-changes` 基线、台账与回滚记录。

## 5. 服务

按 [`enabled-services.txt`](snapshot/2026-12-20/enabled-services.txt) 对照启用；T480s 上需要
特别确认的非默认项包括 `dsh-web.service`、`dsh-wakatime.timer`、`superwhisper.service`、
`owed.service`，以及 `ufw.service` / `docker.socket` 等按需服务。

## 6. 验证

- 私有仓执行 `scripts/machine-changes status`，应显示 `✓ 与基线一致`，台账无待填；
- `hyprctl configerrors` 为空；`dsh-doctor` 与 `dsh-wakatime doctor` 通过；
- About、屏保、壁纸与 Papercraft 图标符合私有仓当前配方；
- Elyms 主题/壁纸和 About 图片可从本 profile 的 `assets/elyms/` 取用（`theme/` 对应
  `~/.config/omarchy/themes/elyms/`，`branding/` 对应 `~/.config/omarchy/branding/`）；
- 确认没有复制 ROG 的 `shell.json`、Rime 配置、voxtype 单元或 NVIDIA 包。
