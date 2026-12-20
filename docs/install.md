# 安装：装到 Omarchy 4.x 上（当前基线 4.6）

根目录的 [`README.md`](../README.md) 只给最短的一套命令；这里是完整步骤——软件包清单、
`install.sh` 的行为、生效命令、壁纸拉取，以及仓库的目录结构。

> 本文描述当前可部署的 [`rog-m16-edge`](../profiles/rog-m16-edge/profile.md) profile
> （仓库顶层的四棵树）。其他机器先看 [`profiles/`](../profiles/README.md) 与
> [`new-machine.md`](new-machine.md)；T480s 的完整配置在私有仓，不要套用本页的 ROG 树。

> 3.8.2 的配置长期维护在分支 [`legacy/3.8`](https://github.com/CAI991108/omarchy-NTE/tree/legacy/3.8)
> （tag `omarchy-3.8.2` 是断代当天的快照），本文只针对 4.x；那一代的迁移说明见
> [`omarchy-4.md`](omarchy-4.md)。

## 1. 克隆

```bash
git clone https://github.com/CAI991108/omarchy-NTE.git ~/omarchy-NTE
cd ~/omarchy-NTE
```

## 2. 安装软件包（**需要 sudo，请先人工过一遍清单**）

```bash
# ROG profile 的额外包（42 个）—— 清单来自 profiles/rog-m16-edge/packages.desired.txt
less profiles/rog-m16-edge/packages.desired.txt
sudo pacman -S --needed - < profiles/rog-m16-edge/packages.desired.txt

# AUR / 外来包（4 个）
cat profiles/rog-m16-edge/packages.aur.txt
omarchy pkg aur add $(< profiles/rog-m16-edge/packages.aur.txt)
```

`profiles/rog-m16-edge/snapshot/2026-12-16/` 是抓取时的观测：完整显式包在
`pacman-explicit.txt`（222 个，含 Omarchy 基准包），环境、服务、扩展与配置清点也在同目录；
它们用于核对差异，不是安装目标。

## 3. 部署配置

```bash
./install.sh --dry-run     # 先看会改什么，不写入任何文件
./install.sh               # 真正部署
./install.sh --wallpapers  # 可选：额外拉取当前主题的壁纸（默认不联网）
```

> ⚠️ **在已经配置好的机器上不要裸跑 `./install.sh`。** 当前四棵树是从 ROG 机器抓取的快照，全量部署会把
> 快照写回 live：`~/.config/git/config` 的 `[user]` / `[credential]` 会被去掉（丢 git 身份），
> `mimeapps.list` 会覆盖成当前快照（含 Omarchy 写出的浏览器/编辑器默认关联），
> `~/.XCompose` 里的姓名/邮箱会被换成占位符，另外还会装上 lazydocker 配置和
> `bin/dsh-doctor`。**新的 ROG profile 机器**上全量部署才是
> 预期用法；在已配置的机器上请先 `--dry-run`，或只跑需要的子集（如 `--wallpapers-only`）。

**换机器**（台式机 / 另一台笔记本）请照 [`new-machine.md`](new-machine.md)：
装什么包、哪些配置能直接部署、哪些机器相关的要重建、以及手动手册。

### `install.sh` 的行为

- **先备份**：整个 `~/.config` 快照到 `~/.config.bak.omarchy-NTE.<时间戳>`；
  每个被覆盖的文件另存为 `<文件>.bak.<时间戳>`。**不删除任何东西。**
- **幂等**：内容相同的文件直接跳过，可以反复运行。
- **重建符号链接**：`config/` 里跟随主题的符号链接（目前只有
  `btop/themes/current.theme`，指向 `~/.local/state/omarchy/current/theme/`）会被重新建立，
  并把其中的家目录路径改写为当前用户的 `$HOME`（它是主题自动跟随的关键）。
- **壁纸可选拉取**：`--wallpapers[=<theme>|all]` 会从独立仓库
  [`omarchy-NTE-wallpaper`](https://github.com/CAI991108/omarchy-NTE-wallpaper)
  读 `manifests/wallpapers.tsv`，逐张校验 sha256 后扁平安装到
  `~/.config/omarchy/backgrounds/<theme>/`。不带该参数时完全不联网；
  `--dry-run` 也不会联网。主仓库自带的壁纸按 sha 识别并跳过。
- **只拉壁纸**：`--wallpapers-only` 只做自带壁纸 + `--wallpapers` 的拉取，跳过整树快照、
  其它配置树、符号链接、systemd 和 fcitx5；被覆盖的壁纸仍然逐个备份。
- **保留可执行位**：钩子必须是可执行的，否则 Omarchy 不会运行它。
- **不碰 sudo**：只写 `$HOME` 里的文件。

DSH profile 的依赖（`--dsh-deps`，默认不联网）见 [`../dsh/README.md`](../dsh/README.md)。

## 4. 让改动生效

```bash
omarchy restart shell      # Quickshell：bar / 通知 / 空闲
omarchy restart terminal   # 终端字体与配色
hyprctl reload             # Hyprland 配置
hyprctl configerrors       # 确认没有配置错误
omarchy restart xcompose   # 输入法（fcitx5，顺带载入 ~/.XCompose）
omarchy-theme-set-icons    # 重新绘制 Papercraft 用户覆盖层里的自定义图标
```

自定义图标只在当前图标集是 `Papercraft` 时生效（切主题会自动重绘；切到 Arcade / Original
会回退到通用图标）。

## 5. 壁纸

默认壁纸随 `config/omarchy/backgrounds/catppuccin/` 一起部署，保证离线装完就有桌面。

更多壁纸在独立仓库 [`omarchy-NTE-wallpaper`](https://github.com/CAI991108/omarchy-NTE-wallpaper)：
画廊 <https://cai991108.github.io/omarchy-NTE-wallpaper/>。按主题拉取：

```bash
./install.sh --wallpapers                  # 当前主题（读 Omarchy 的 theme.name）
./install.sh --wallpapers=catppuccin       # 指定主题
./install.sh --wallpapers=all              # 清单里的所有主题
./install.sh --dry-run --wallpapers=all    # 只打印计划，不联网、不写盘
./install.sh --wallpapers-only --wallpapers  # 只拉壁纸，跳过其它所有部署步骤
```

`--wallpapers-only` 只部署 `config/omarchy/backgrounds/`（自带那张）并可选拉取，跳过整树快照、
其它配置树、符号链接、systemd 单元和 fcitx5。换壁纸时不必重跑整次部署，也不会动到别的配置。

安装器读 `manifests/wallpapers.tsv`（`WALLPAPERS_BASE` 可覆盖下载前缀，默认 GitHub raw），
逐张 sha256 校验后扁平放进 `~/.config/omarchy/backgrounds/<theme>/`。
下载带重试（GitHub raw 在国内网络下会丢连接）；重试后仍失败只警告，不会中断配置部署。
装完按 <kbd>Super</kbd>+<kbd>Ctrl</kbd>+<kbd>W</kbd> 切换（<kbd>Super</kbd>+<kbd>Ctrl</kbd>+<kbd>Space</kbd>
也绑在同一个背景菜单上）。

拉取契约（为什么用清单、为什么不塞进主仓库）见
[`adr/0001-wallpaper-pull-contract.md`](adr/0001-wallpaper-pull-contract.md)。

## 6. 目录结构

```
omarchy-NTE/
├── install.sh                       # 复制式部署：先备份、幂等、支持 --dry-run / --wallpapers / --wallpapers-only
├── assets/                          # README 用的压缩预览图（assets/dsh/ 是 DSH 截图）
├── home/                            # 镜像 ~/ 的顶层点文件（.bashrc / .bash_profile / .XCompose）
├── config/                          # 镜像 ~/.config（只含用户改动；当前属于 ROG profile）
│   ├── hypr/ alacritty/ ghostty/ kitty/ btop/
│   ├── fcitx5/                      # 输入法（Theme / Font 在这里）
│   ├── omarchy/
│   │   ├── shell.json               # bar / 通知 / 空闲（Quickshell）
│   │   ├── branding/                # fastfetch + 锁屏字画
│   │   ├── backgrounds/catppuccin/  # 当前壁纸
│   │   ├── icons/papercraft/        # Clash / CUHK VPN / 高级网络配置 的自定义图标模板
│   │   ├── defaults/ language       # 默认 agent/听写、界面语言
│   │   └── themes/                  # 自定义主题目录（本机 Aether 主题不在本仓）
│   ├── systemd/ fontconfig/conf.d/ git/ ...
│   └── *.conf  mimeapps.list 等散文件
├── dsh/                             # DSH (AI 界面) profile 与本地插件
│   ├── profiles/web/                # → ~/.dsh/profiles/web
│   └── plugins/                     # → ~/.dsh/plugins（dsh-brand-cover、dsh-effort-slider）
└── profiles/                        # 机器 profile（ADR-0005）
    ├── README.md
    ├── rog-m16-edge/                # profile、换机清单、desired 清单、snapshot
    └── t480s-stable/                # 薄 profile、desired 清单、snapshot
```
