# 新机器：装什么、改什么

在另一台台式机 / 笔记本上装 Omarchy 后，照这份清单把本机的软件与自定义补齐。
**这是清单，不是一键脚本**：能自动的都在 `config/`、`dsh/`、`bin/`、`home/`（`install.sh` 部署）；
机器相关和带密钥的部分在 §3.2，只能手工重建或搬运。

基线（2026-12-07 抓取，`main`）：ASUS ROG Zephyrus M16 · Omarchy edge `4.0.0.r8269` ·
Arch `linux 7.3.5` · NVIDIA RTX 4060 Laptop（`nvidia-open-dkms`）· btrfs + limine + snapper ·
Hyprland + Quickshell · fcitx5 5.1.23 + Rime · 主题 Catppuccin · 终端 foot。

数据来源：`packages/pacman-explicit.txt`、`packages/aur-explicit.txt`、
`packages/environment.txt`、`packages/enabled-services.txt`、`packages/vscode-extensions.txt`、
`packages/config-inventory.txt`。

---

## 1. 先决条件

1. **装 Omarchy 4.x**。本机跑的是 edge 通道（`omarchy-dev`），与发布版的差异见
   [`omarchy-4.md`](omarchy-4.md)。edge 与发布版在包集合上会差一截（本机 `omarchy-dev`、
   `omarchy-settings-dev`、`omarchy-keyring` 都是 edge 的）。
2. **文件系统**：btrfs + limine + snapper。注意 snapper 的 `root` 只快照 `/`，`/home` 在快照外
   —— 配置回滚要靠备份（见 ledger `topics/omarchy-update/`）。
3. **内核**：本机用 Arch 官方 `linux` + `linux-headers` + `nvidia-open-dkms`，**不是** Omarchy 的
   `linux-omarchy-*`。换机时先决定用哪套内核，再决定 NVIDIA 包（见 §5）。
4. **会话**：sddm + Hyprland + Quickshell，均由 Omarchy 提供。

## 2. 软件

### 2.1 Omarchy 自带，不用管

基准显式包在 `/usr/share/omarchy/install/omarchy-{base,other,x86_64-only}.packages`（并集 252 个）。
其中一大半是**硬件变体**（Apple T2、Surface、各家 ASUS 音频 quirk、多个内核分支），
装 Omarchy 时按机型自动挑选，不需要手工照抄。本机 `pacman -Qqen` 与基准的差集见 §2.2。

### 2.2 本机在基准之上额外装的（32 个）

按用途分组；标「可跳过」的按新机器需要删。

| 包 | 用途 / 备注 |
|---|---|
| **系统与内核** | |
| `linux` `linux-headers` | Arch 官方内核（本机不用 omarchy 内核） |
| `intel-ucode` | Intel 微码；AMD 机器换 `amd-ucode` |
| `efibootmgr` `sudo` `mkinitcpio` | 基础系统工具 |
| `nvme-cli` `smartmontools` | 磁盘健康检查 |
| `lib32-nvidia-utils` | NVIDIA 32 位；无独显/不玩游戏可跳过 |
| **桌面应用** | |
| `chromium` | 浏览器 |
| `visual-studio-code-bin` | 编辑器（来自 Omarchy 仓库，不是 AUR） |
| `libreoffice-fresh-zh-cn` | 中文 Office |
| `kdenlive` | 视频剪辑（可跳过） |
| `xournalpp` | 手写 / PDF 批注（可跳过） |
| `moonlight-qt` | 游戏串流（可跳过） |
| `mpv` | 播放器 |
| `lazydocker` | Docker TUI（配置见 `config/lazydocker/`） |
| **网络 / VPN** | |
| `openconnect` `networkmanager-openconnect` `network-manager-applet` | CUHK VPN 的 openconnect 工具链与网络托盘（`cuhk-vpn` 用 CLI 那部分；托盘可跳过） |
| `xorg-xsetroot` | X 小工具；没有任何包依赖它，可跳过 |
| **输入法 / 字体** | |
| `fcitx5-configtool` `fcitx5-rime` | 输入法配置与 Rime 引擎（配置见 `config/fcitx5/`） |
| `noto-fonts-cjk` | 中日韩字形 |
| `ttf-ia-writer` | 写作字体（iA Writer 系列） |
| **语音 / 主题** | |
| `voxtype-bin` | 语音听写引擎（见 §3.5） |
| `owe-lockfeed` | OWE 主题的锁屏信息源 |
| **开发** | |
| `clang` `llvm` | C/C++ 工具链 |
| **Omarchy 通道** | |
| `omarchy-dev` `omarchy-settings-dev` `omarchy-keyring` | edge 通道相关；用发布版就不需要 |

### 2.3 AUR（4 个）

| 包 | 用途 |
|---|---|
| `hyprmoncfg-bin` | 显示器配置 daemon（bar 插件 `crmne.hyprmoncfg` 的后端） |
| `mihomo-bin` | Clash 内核（`bin/clash-vpn` 用它） |
| `metacubexd-bin` | mihomo 的 Web 面板 |
| `pokemon-colorscripts-git` | 终端宝可梦像素画（`~/.bashrc` 里调用，可跳过） |

### 2.4 其他安装源

- **mise**：工具全部来自 Omarchy 的 `/etc/mise/conf.d/omarchy-tools.toml`（node、gh、claude、codex、
  dsh、kimi、npm 等）；用户级只有 `~/.config/mise/config.toml` 的 `[settings.upgrade]`（仓库里有，
  随部署落地），新机器不用手动装；DSH 需要登录（§3.4）。
- **VS Code 扩展**：55 个，清单在 `packages/vscode-extensions.txt`。批量安装：
  `xargs -n1 code --install-extension < packages/vscode-extensions.txt`
- **没有** flatpak / cargo / pipx / `npm -g` 装的东西（`~/.cargo/env` 是历史残留）。
- **字体**：除 pacman 的 `noto-fonts-cjk`、`ttf-ia-writer` 外，Omarchy 自带
  `ttf-jetbrains-mono-nerd-basic`（终端字体）。

### 2.5 服务

完整快照：`packages/enabled-services.txt`。需要你决定的非默认项：

| 服务 | 说明 |
|---|---|
| `sshd` + `ufw` | 局域网 SSH；规则与端口见 ledger `topics/ssh-lan/`、`docs/notes` |
| `docker.socket` | Docker 按需启动 |
| `mihomo` | **disabled**，Clash 由 `clash-vpn` 按需拉起 |
| `owed.service`（user） | OWE 主题 daemon |
| `hyprmoncfgd.service`（user） | 显示器配置 daemon（插件自带） |
| `dsh-wakatime.timer`（user） | WakaTime 同步（需 key，见 §3.2） |
| `voxtype-idle.timer`（user） | 听写空闲自停 |

其余（pipewire / wireplumber / sddm / NetworkManager / bluetooth / cups / avahi / thermald /
intel_lpmd / limine-snapper-sync / systemd-*）属于 Omarchy 或硬件默认。

## 3. 配置与设置

### 3.1 本仓已收录，部署即可

`install.sh` 会把四棵树拷到 `$HOME`（先备份、幂等）。**先看 [`AGENTS.md`](../AGENTS.md)
的警告**：不要在这台已经配置好的机器上裸跑；新机器上也不要无条件全量，先 `--dry-run`。
完整步骤（软件包、`install.sh` 行为、壁纸）见 [`install.md`](install.md)。

| 树 | 内容 |
|---|---|
| `config/` | 终端四件套（foot / kitty / ghostty / alacritty，字号 10）、fcitx5（Rime + 默认中文）、bar 布局（`omarchy/shell.json`）、键位（`hypr/bindings.lua`）、菜单扩展（`omarchy/extensions/omarchy-menu.jsonc`，含 voxtype 与主题选择器）、About/屏保字画（`omarchy/branding/`）、Hyprland sunset、mise、systemd user 单元（dsh-web / dsh-wakatime / voxtype-idle）、lazydocker、herdr、git（剥掉身份段）、mimeapps、chromium flags、btop 主题链接 |
| `dsh/` | DSH profile（`profiles/web`）+ 两个本地插件（brand-cover、effort-slider） |
| `bin/` | `dsh-web-open`、`dsh-doctor`、`dsh-wakatime`、`voxtype-ctl`、`clash-vpn`、`cuhk-vpn`、`cliamp-bilibili`、`cliamp-sync-bilibili`、`kimi` |
| `home/` | `~/.bashrc`（whisper 探针、pokemon）、`~/.bash_profile`、`~/.XCompose`（**姓名/邮箱是占位符**，部署后自己改） |

部署后**必须重设 git 身份**（仓库里的 `config/git/config` 刻意没有 `[user]`/`[credential]` 段）。

### 3.2 只在机器上，本仓没有内容（新机器要重建或手工搬）

这些是「换了机器就没了」的东西；逐项来源：

| 项目 | 本机位置 | 重建方式 |
|---|---|---|
| 显示器布局 / hyprmoncfg profiles | `~/.config/hyprmoncfg/profiles/{internal-only,txb116-lab}.*` | 在新机器用 hyprmoncfg 重新保存（recipe：ledger `topics/monitor-profiles/`） |
| Clash 配置与订阅 | `~/.config/mihomo/config.yaml`（600，**永不入库**） | 用 ledger `topics/clash-vpn/config.yaml.in` 模板填订阅；`bin/clash-vpn` 从这份读 secret |
| mihomo systemd 单元 | `/etc/systemd/system/mihomo.service` | ledger `topics/clash-vpn/mihomo.service` |
| VPN 账号（CUHK） | `cuhk-vpn` 首次运行交互输入 | 直接跑 `cuhk-vpn` |
| git 身份 | `~/.config/git/config` 的 `[user]`/`[credential]` | `git config --global user.name/user.email`；`gh auth login` 配 credential helper |
| WakaTime key | `~/.wakatime.cfg`（600） | 写入 key 后 `dsh-wakatime doctor` 验证 |
| DSH 登录态 / provider | `~/.dsh`（provider 登录；`cordis.patch.yml` 在仓库） | `dsh` 登录 `deepseek-account`，再 `./install.sh --dsh-deps` |
| Claude / Codex 的 DeepSeek 接入 | `~/.claude/settings.json`、`~/.codex/config.toml`、`~/.codex/models.json` | ledger `topics/deepseek-agent-cli/install.sh` |
| voxtype 用户配置与模型 | `~/.config/voxtype/config.toml`、`~/.local/share/voxtype/models/`（本机 2.0 GB） | 装 `voxtype-bin` 后首次运行下载模型；模型按机器选（§5） |
| 指纹解锁 | `/etc/pam.d/omarchy-lock-fingerprint` | `omarchy-setup-security-fingerprint` |
| SSH 授权公钥 | `~/.ssh/authorized_keys` | 从旧机器/密码管理器搬 |
| DNS / resolved | `/etc/systemd/resolved.conf`（本机没有 `20-omarchy-dns.conf`） | 用 `omarchy-dns` 重设，或照旧机器内容写 |
| 防火墙 / sshd | `/etc/ufw/{user,user6}.rules`、`/etc/ssh/sshd_config.d/*.conf` | ledger `topics/ssh-lan/`；`ufw` 规则按需重加 |
| nvim 用户配置 | `~/.config/nvim/`（Omarchy 的 `omarchy-nvim` 包提供基线） | `topics/nvim-lint/` 的 recipe + 旧机器内容 |
| hyprmoncfg 插件本体 | `~/.config/omarchy/plugins/crmne.hyprmoncfg`（git clone） | `omarchy plugin add`/重新 clone；本仓只跟踪作者自己的 `zcai.voxtype` |

### 3.3 私有 recipe（ledger 仓，逐项对应）

「为什么改、怎么回滚、怎么验证」在私有仓 `CAI991108/ROG-Zephyrus-M16-workspace` 的 `topics/`；
本机路径是 `~/文档/deepseek-harness/default-workspace/`。

| topic | 管什么 | 对应本仓 |
|---|---|---|
| `about-branding` | About 页 fastfetch 的 braille 画 | `config/omarchy/branding/about.txt` |
| `screensaver` | 屏保字画 | `config/omarchy/branding/screensaver.txt` |
| `omarchy-themes` | 主题选择器只留 7 个（`theme-picker.sh`） | `config/omarchy/extensions/omarchy-menu.jsonc`（`appearance.theme` 指到该脚本） |
| `voxtype` | 按需听写、按电源选模型 | `bin/voxtype-ctl` + `config/systemd/user/voxtype-idle.*` + `config/omarchy/plugins/zcai.voxtype/` |
| `clash-vpn` | Clash 作为本机开关 | `bin/clash-vpn`（密钥不进仓） |
| `cliamp` | B 站歌单同步 | `bin/cliamp-*` |
| `deepseek-agent-cli` | claude / codex 接 DeepSeek API | 不在本仓（`~/.claude`、`~/.codex`） |
| `monitor-profiles` | 外接屏布局与 hyprmoncfg 修复 | 不在本仓（`~/.config/hyprmoncfg/`） |
| `audio-route-mute` | 3.5mm 插拔后静音修复 | 不在本仓（系统） |
| `ssh-lan` | 局域网 SSH / 关密码登录 | 不在本仓（`/etc/ssh`、`ufw`） |
| `nvim-lint` | nvim 的 shellcheck / ruff / shfmt | 不在本仓（`~/.config/nvim`） |
| `boot-repair` | limine / ESP 急救脚本 | 不在本仓（`/boot`、`/etc/default/limine`） |
| `omarchy-update` | edge 升级、备份与回滚 | 不在本仓（过程脚本） |

### 3.4 DSH

- `dsh/` 部署到 `~/.dsh`；`./install.sh --dsh-deps` 装 profile 依赖；
  `bin/dsh-doctor` 做五项自检（退出码 0/1）。
- 新机器：`dsh` 登录 → `--dsh-deps` → `dsh-doctor` 全绿。

### 3.5 语音、主题与壁纸

- **voxtype**：`voxtype-bin` + 本仓的 `bin/voxtype-ctl` 与 systemd 单元；`systemctl --user enable
  --now voxtype-idle.timer`。接电走独显 + `large-v3-turbo`、电池走核显 + `small`；
  无独显的机器用 `voxtype-ctl use small`。
- **主题**：`omarchy theme set "Catppuccin"`；选择器只显示 7 个（ledger `omarchy-themes`）。
- **壁纸**：`./install.sh --wallpapers=catppuccin`（从 `omarchy-NTE-wallpaper` 拉取并校验 sha256）；
  自带那张随部署落地。

## 4. 手动手册（按顺序）

1. 装 Omarchy（edge 或发布版，见 §1）。
2. 装额外包：`sudo pacman -S --needed - < packages/pacman-explicit.txt`（含 Omarchy 已有的包，
   `--needed` 会跳过；先 `less` 过一遍，去掉 §2.2 标「可跳过」和不适用的硬件包）。
3. AUR：`yay -S hyprmoncfg-bin mihomo-bin metacubexd-bin pokemon-colorscripts-git`。
4. VS Code 扩展：`xargs -n1 code --install-extension < packages/vscode-extensions.txt`。
5. 克隆本仓到 `~/omarchy-NTE`，`./install.sh --dry-run` 逐项确认后部署（含 `home/` 的点文件）。
6. 把 `~/.XCompose` 里的 `Your Name` / `you@example.com` 改成自己的，再 `omarchy-restart-xcompose`；
   重设 git 身份 + `gh auth login`；跑一次 `./install.sh --dry-run`，确认 `git/config` 与 `.XCompose` 已不列。
7. `./install.sh --dsh-deps` → `dsh` 登录 → `bin/dsh-doctor` 全绿。
8. WakaTime key → `systemctl --user enable --now dsh-wakatime.timer`。
9. VPN：`cuhk-vpn` 首次输入账号；Clash 放好 `~/.config/mihomo/config.yaml` 后 `clash-vpn on`。
10. voxtype：装包、下载模型、enable timer，按机器选模型。
11. 显示器：hyprmoncfg 保存 profile（ledger `monitor-profiles`）。
12. 主题与壁纸：`omarchy theme set "Catppuccin"`；`./install.sh --wallpapers=catppuccin`。
13. 系统服务：对照 `packages/enabled-services.txt` enable 需要的项。
14. 收尾验证：`hyprctl configerrors` 为空、`./install.sh --dry-run` 只剩刻意例外、
    `dsh-doctor` 绿、`systemctl --user status dsh-wakatime.timer`、听写 `SUPER+H` 可用。

## 5. 三台机器的差异

| 项 | 这台（ROG M16） | 台式机 | 另一台笔记本 |
|---|---|---|---|
| GPU | NVIDIA RTX 4060 Laptop | 按实际（有独显才装 nvidia 包） | 核显则跳过 `nvidia*`、`lib32-nvidia-utils` |
| 内核 | Arch 官方 `linux` | 同左，或 omarchy 内核 | 同左 |
| 麦克风/听写 | 独显 + `large-v3-turbo`（接电） | 固定 turbo（无电池） | 核显/CPU → `voxtype-ctl use small` |
| 显示器 | 内屏 + 工位外接（`internal-only` / `txb116-lab`） | 用 hyprmoncfg 新建 profile | 新建内屏 profile |
| 微码 | `intel-ucode` | 按 CPU 换 `amd-ucode` | 按 CPU |
| 电源 | `power-profiles-daemon` | 同左 | 同左 |
| 硬件 quirk | 用 Omarchy 基准里的机型包 | 按机型 | 按机型 |

## 6. 已知坑（换机时先看）

- **别裸跑 `./install.sh`**：仓库是快照，全量部署会覆盖 live。详见 [`AGENTS.md`](../AGENTS.md)
  顶部警告；先 `--dry-run`，再决定。
- **git 身份**：仓库里的 `git/config` 没有 `[user]`/`[credential]`，部署后必须重设。
- **`~/.XCompose`**：仓库里身份行是占位符；在这台机器上裸部署会把真实姓名/邮箱覆盖掉。
- **`/boot` 与 limine**：`/boot` 是 2G ESP，容易满；limine 菜单与 ESP 的急救见 ledger `boot-repair`。
- **音频插拔静音**：3.5mm 插拔后扬声器可能永久静音，见 ledger `topics/audio-route-mute/`。
- **HDR / DP 链路**：外接屏 HDR 切换有已知的链路失败记录，见 ledger `docs/notes/hdr-toggle-dp1-link-failure.md`。
- **`/home` 不在 snapper 快照内**：配置回滚靠 `topics/omarchy-update/backup-config.sh`。
