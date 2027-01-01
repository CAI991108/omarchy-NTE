# ROG Zephyrus M16（edge）新机器清单

这是 `profiles/rog-m16-edge` 的换机清单；profile 声明见 [profile.md](profile.md)，
通用选择流程见 [`docs/new-machine.md`](../../docs/new-machine.md)。仓库当前顶层的四棵树
就是本 profile 的配置来源；本仓没有整树安装脚本，按文件对比后取用。T480s 是另一个薄 profile，不要用
这份清单代替它。

**这是清单，不是一键脚本**：配置来源在 `config/`、`dsh/`、`bin/`、`home/`（逐文件取用）；
机器相关和带密钥的部分在 §3.2，只能手工重建或搬运。

基线（2026-12-16 重抓，`main`）：ASUS ROG Zephyrus M16 · Omarchy edge `4.6.0.r9220.g71f8737-1` ·
运行内核 `7.3.6-18-omarchy`（另装 Arch `linux 7.3.8` 备用）· NVIDIA RTX 4060 Laptop（`nvidia-open`
620.85.02 预编译模块）· btrfs + limine + snapper · greetd + omarchy-splash + Hyprland 0.57.2 +
Quickshell · fcitx5 5.1.25 + Rime · 主题 Catppuccin · 终端 foot。

数据来源（抓取时的观测，不是安装目标）：[`pacman-explicit.txt`](snapshot/2026-12-16/pacman-explicit.txt)、
[`aur-explicit.txt`](snapshot/2026-12-16/aur-explicit.txt)、
[`environment.txt`](snapshot/2026-12-16/environment.txt)、
[`enabled-services.txt`](snapshot/2026-12-16/enabled-services.txt)、
[`vscode-extensions.txt`](snapshot/2026-12-16/vscode-extensions.txt)、
[`config-inventory.txt`](snapshot/2026-12-16/config-inventory.txt)。

---

## 1. 先决条件

1. **装 Omarchy 4.x**。本机跑的是 edge 通道（`omarchy-dev`），与发布版的差异见
   [`omarchy-4.md`](../../docs/omarchy-4.md)。edge 与发布版在包集合上会差一截（本机 `omarchy-dev`、
   `omarchy-settings-dev`、`omarchy-keyring` 都是 edge 的）。
2. **文件系统**：btrfs + limine + snapper。注意 snapper 的 `root` 只快照 `/`，`/home` 在快照外
   —— 配置回滚要靠备份（见 ledger `topics/omarchy-update/`）。
3. **内核**：本机现在运行 Omarchy 的 `linux-omarchy`（`7.3.6-18`）配预编译
   `linux-omarchy-nvidia-open` + `nvidia-open`（驱动 620.85.02）；Arch 官方 `linux` +
   `linux-headers`（7.3.8）仍装着作备用。4.6 之前是 `linux` + `nvidia-open-dkms`，
   这条旧路线已不在用。换机时先决定用哪套内核，再决定 NVIDIA 包（见 §5）。
4. **会话**：greetd（4.6 起取代 sddm，sddm 仍在但已 disabled）+ omarchy-splash + Hyprland +
   Quickshell，均由 Omarchy 提供。图形会话通过 UWSM 启动。

## 2. 软件

### 2.1 Omarchy 自带，不用管

基准显式包在 `/usr/share/omarchy/install/omarchy-{base,other,x86_64-only}.packages`（本机这一版并集 231 个）。
其中一大半是**硬件变体**（Apple T2、Surface、各家 ASUS 音频 quirk、多个内核分支），
装 Omarchy 时按机型自动挑选，不需要手工照抄。本机 `pacman -Qqen` 与基准的差集见 §2.2。

### 2.2 本机在基准之上额外装的

按用途分组；标「可跳过」的按新机器需要删。安装清单是
[`packages.desired.txt`](packages.desired.txt)；这里列出的完整
[`pacman-explicit.txt`](snapshot/2026-12-16/pacman-explicit.txt) 是抓取时的观测，包含
Omarchy 基准包，不要拿来当作安装目标。

| 包 | 用途 / 备注 |
|---|---|
| **系统与内核** | |
| `linux-omarchy` `linux-omarchy-headers` | 当前运行的内核（7.3.6-18） |
| `linux-omarchy-nvidia-open` `nvidia-open` | 4.6 起的预编译 NVIDIA 模块（620.85.02；取代 `nvidia-open-dkms`） |
| `linux` `linux-headers` | Arch 官方内核（7.3.8，当前仅作备用） |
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
| **开发 / agent CLI** | |
| `clang` `llvm` | C/C++ 工具链 |
| `claude-code` `deepseek-dsh` `github-cli` `kimi-code` `openai-codex` | 4.6 起由系统包提供（`/usr/bin/claude`、`/usr/bin/dsh` 等），不再由 mise 逐个装 |
| `dotnet-runtime-10.0` | pinta 仍要 10.0；Arch 的 `dotnet-runtime` 滚动到 11 时靠这个版本化包 |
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

- **mise**：现在主要是 node（`~/.config/mise/config.toml` 固定 26.13.1，pnpm 随该 node 安装）；
  4.6 把 gh / claude / codex / dsh / kimi / playwright / uv 等改成系统包（`/usr/bin/...`），
  不再从 mise 的 shim 走。用户级配置随 profile 取用；DSH 需要登录（§3.4）。
- **VS Code 扩展**：55 个，清单在 `snapshot/2026-12-16/vscode-extensions.txt`。批量安装：
  `xargs -n1 code --install-extension < profiles/rog-m16-edge/snapshot/2026-12-16/vscode-extensions.txt`
- **没有** flatpak / cargo / pipx / `npm -g` 装的东西（`~/.cargo/env` 是历史残留）。
- **字体**：除 pacman 的 `noto-fonts-cjk`、`ttf-ia-writer` 外，Omarchy 自带
  `ttf-jetbrains-mono-nerd-basic`（终端字体）。

### 2.5 服务

完整快照：`profiles/rog-m16-edge/snapshot/2026-12-16/enabled-services.txt`。需要你决定的非默认项：

| 服务 | 说明 |
|---|---|
| `sshd` + `ufw` | 局域网 SSH；规则与端口见 ledger `topics/ssh-lan/`、`docs/notes` |
| `docker.socket` | Docker 按需启动 |
| `mihomo` | **disabled**，Clash 由 `clash-vpn` 按需拉起 |
| `owed.service`（user） | OWE 主题 daemon |
| `hyprmoncfgd.service`（user） | 显示器配置 daemon（插件自带） |
| `dsh-wakatime.timer`（user） | WakaTime 同步（需 key，见 §3.2） |
| `dsh-health.timer`（user） | DSH 每日体检（脚本不在本仓，按 ledger `topics/dsh-health/install.sh` 装） |
| `voxtype-idle.timer`（user） | 听写空闲自停 |
| `greetd.service` | 登录器（4.6 起取代 sddm） |
| `ssh-agent.socket` / `ssh-tpm-agent.socket`（user） | 4.6 的安全迁移把 SSH agent 切到 TPM agent；`SSH_AUTH_SOCK` 见 `config/environment.d/95-ssh-tpm-agent.conf` |

其余（pipewire / wireplumber / NetworkManager / bluetooth / cups / avahi / thermald /
intel_lpmd / limine-snapper-sync / nvidia-powerd / omarchy-clock-resync / omarchy-hibernate-swap /
systemd-*）属于 Omarchy 或硬件默认。`sddm.service` 仍在包里，但已 disabled。

## 3. 配置与设置

### 3.1 本仓已收录，按需复制

仓库没有整树安装脚本。`config/`、`dsh/`、`bin/`、`home/` 是 ROG profile 的配置来源；
复制前逐文件对比，**不要把整棵树覆盖到现有机器**。**先看 [`AGENTS.md`](../../AGENTS.md)
的警告**；机器专属和密钥项按 §3.2 手工处理。下面四棵树各管什么：

| 树 | 内容 |
|---|---|
| `config/` | 终端四件套（foot / kitty / ghostty / alacritty，字号 10）、fcitx5（Rime + 默认中文）、CJK fontconfig（`fontconfig/conf.d/`）、bar 布局（`omarchy/shell.json`）、键位（`hypr/bindings.lua`）、菜单扩展（`omarchy/extensions/omarchy-menu.jsonc`，含 voxtype 与主题选择器）、About/屏保字画（`omarchy/branding/`）、语言与听写选择（`omarchy/language`、`omarchy/defaults/dictation`）、自定义图标（`omarchy/icons/papercraft/`）、Hyprland sunset、mise、systemd user 单元与 drop-in（dsh-web / dsh-wakatime / voxtype-idle / hyprmoncfgd / ssh-tpm-agent）、environment.d、uwsm 语言环境、lazydocker、herdr、git（剥掉身份段）、mimeapps、chromium flags、btop 主题链接 |
| `dsh/` | DSH profile（`profiles/web`）+ 两个本地插件（brand-cover、effort-slider） |
| `bin/` | `dsh-web-open`、`dsh-doctor`、`dsh-wakatime`、`voxtype-ctl`、`clash-vpn`、`cuhk-vpn`、`cliamp-bilibili`、`cliamp-sync-bilibili`（`kimi` 在 4.6 已由 `kimi-code` 系统包接替，旧的 mise wrapper 已删） |
| `home/` | `~/.bashrc`（whisper 探针、pokemon）、`~/.bash_profile`、`~/.XCompose`（**姓名/邮箱是占位符**，复制后自己改） |

`config/btop/themes/current.theme` 是相对软链，按文件复制时保留软链（不要用会解引用的复制方式）。
复制后**必须重设 git 身份**（仓库里的 `config/git/config` 刻意没有 `[user]`/`[credential]` 段）。
自定义图标只有当前图标集是 `Papercraft` 时生效；复制后执行 `omarchy-theme-set-icons`
（或切一次主题）重绘，四个图标分别对应 Clash 两个入口、CUHK VPN 和「高级网络配置」。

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
| DSH 登录态 / provider | `~/.dsh`（provider 登录；`cordis.patch.yml` 在仓库） | `dsh` 登录 `deepseek-account`，再在 `~/.dsh/profiles/web` 跑 `pnpm install --frozen-lockfile` |
| Claude / Codex 的 DeepSeek 接入 | `~/.claude/settings.json`、`~/.codex/config.toml`、`~/.codex/models.json` | ledger `topics/deepseek-agent-cli/install.sh` |
| voxtype 用户配置与模型 | `~/.config/voxtype/config.toml`、`~/.local/share/voxtype/models/`（本机 2.0 GB） | 装 `voxtype-bin` 后首次运行下载模型；模型按机器选（§5） |
| 指纹解锁 | `/etc/pam.d/omarchy-lock-fingerprint` | `omarchy-setup-security-fingerprint` |
| SSH 授权公钥 | `~/.ssh/authorized_keys` | 从旧机器/密码管理器搬 |
| DNS / resolved | `/etc/systemd/resolved.conf`（本机没有 `20-omarchy-dns.conf`） | 用 `omarchy-dns` 重设，或照旧机器内容写 |
| 防火墙 / sshd | `/etc/ufw/{user,user6}.rules`、`/etc/ssh/sshd_config.d/*.conf` | ledger `topics/ssh-lan/`；`ufw` 规则按需重加 |
| nvim 用户配置 | `~/.config/nvim/`（Omarchy 的 `omarchy-nvim` 包提供基线） | `topics/nvim-lint/` 的 recipe + 旧机器内容 |
| hyprmoncfg 插件本体 | `~/.config/omarchy/plugins/crmne.hyprmoncfg`（git clone） | `omarchy plugin add`/重新 clone；本仓只跟踪作者自己的 `zcai.voxtype` |
| 自定义主题 `elyms` / `nanally` / `stellarblade` | `~/.config/omarchy/themes/`（Aether 管理，含大体积视频/背景） | 不在本仓；用 Aether 重建，主题选择器的隐藏脚本见 ledger `topics/omarchy-themes/` |
| Clash / CUHK VPN 桌面入口 | `~/.local/share/applications/{clash-vpn,clash-vpn-panel,cuhk-sz-vpn}.desktop` | 按下方「桌面入口」手工创建；Clash 的也可由 ledger `topics/clash-vpn/install.sh` 生成 |
| DSH 每日体检 | `~/.local/bin/dsh-health-daily`、`~/.config/systemd/user/dsh-health.{service,timer}` | 按 ledger `topics/dsh-health/install.sh` 安装；体检脚本也在 ledger 仓（`scripts/dsh-health.py`），不在本仓 |

#### 桌面入口

这三个入口不在本仓的四棵树里，但图标模板在 `config/omarchy/icons/papercraft/`。
Clash 两个入口由 ledger `topics/clash-vpn/install.sh` 生成，CUHK 的入口一直是手写的；
两边的当前内容都如下（`$HOME` 由当前 shell 展开；图标名与上面的模板同名）：

```bash
cat > ~/.local/share/applications/clash-vpn.desktop <<EOF
[Desktop Entry]
Type=Application
Version=1.5
Name=Clash VPN
Name[zh_CN]=Clash 全局代理
Comment=Start or stop the Clash (mihomo) global TUN proxy
Comment[zh_CN]=启动/关闭 Clash（mihomo）全局 TUN 代理
Exec=/usr/share/omarchy/bin/omarchy-launch-floating-terminal-with-presentation $HOME/.local/bin/clash-vpn toggle
Icon=clash-vpn
Terminal=false
Categories=Network;
Keywords=Clash;Proxy;VPN;mihomo;TUN;
StartupNotify=false
EOF

cat > ~/.local/share/applications/clash-vpn-panel.desktop <<EOF
[Desktop Entry]
Type=Application
Version=1.5
Name=Clash Panel
Name[zh_CN]=Clash 控制面板
Comment=Open the Clash (mihomo) web dashboard
Comment[zh_CN]=打开 Clash 的浏览器面板
Exec=$HOME/.local/bin/clash-vpn panel
Icon=clash-vpn-panel
Terminal=false
Categories=Network;
Keywords=Clash;Proxy;Panel;Dashboard;
StartupNotify=false
EOF

cat > ~/.local/share/applications/cuhk-sz-vpn.desktop <<EOF
[Desktop Entry]
Type=Application
Version=1.5
Name=CUHK-SZ VPN
Name[zh_CN]=香港中文大学(深圳) VPN
Comment=Connect or disconnect the CUHK-SZ VPN (Cisco AnyConnect compatible, via openconnect)
Comment[zh_CN]=连接/断开学校 VPN（Cisco AnyConnect 兼容，使用 openconnect）
Exec=/usr/share/omarchy/bin/omarchy-launch-floating-terminal-with-presentation $HOME/.local/bin/cuhk-vpn toggle
Icon=cuhk-sz-vpn
Terminal=false
Categories=Network;RemoteAccess;
Keywords=VPN;AnyConnect;CUHKSZ;CUHK;
StartupNotify=false
EOF
```

「高级网络配置」不用改桌面入口：系统条目的 `Icon=preferences-system-network` 正好对应
`config/omarchy/icons/papercraft/preferences-system-network.svg.tpl`。创建/改完入口后跑
`omarchy-theme-set-icons`（当前图标集为 Papercraft 时生效）。

### 3.3 私有 recipe（ledger 仓，逐项对应）

「为什么改、怎么回滚、怎么验证」在私有仓 `CAI991108/ROG-Zephyrus-M16-workspace` 的 `topics/`；
本机路径是 `~/文档/deepseek-harness/default-workspace/`。

| topic | 管什么 | 对应本仓 |
|---|---|---|
| `about-branding` | About 页 fastfetch 的 braille 画 | `config/omarchy/branding/about.txt` |
| `screensaver` | 屏保字画 | `config/omarchy/branding/screensaver.txt` |
| `omarchy-themes` | 主题选择器只留 7 个（`theme-picker.sh`） | `config/omarchy/extensions/omarchy-menu.jsonc`（`appearance.theme` 指到该脚本） |
| `voxtype` | 按需听写、按电源选模型 | `bin/voxtype-ctl` + `config/systemd/user/voxtype-idle.*` + `config/omarchy/plugins/zcai.voxtype/` |
| `clash-vpn` | Clash 作为本机开关；两个 Papercraft 自定义图标 | `bin/clash-vpn`；`config/omarchy/icons/papercraft/clash-vpn{,-panel}.svg.tpl`；密钥不进仓 |
| `cuhk-vpn` | CUHK VPN；校徽图标与中文名统一为半角括号 | `config/omarchy/icons/papercraft/cuhk-sz-vpn.svg.tpl`；桌面入口见 §3.2 |
| `network-config` | 高级网络配置的齿轮+网络图标 | `config/omarchy/icons/papercraft/preferences-system-network.svg.tpl`；系统桌面入口不用改 |
| `cliamp` | B 站歌单同步 | `bin/cliamp-*` |
| `deepseek-agent-cli` | claude / codex 接 DeepSeek API | 不在本仓（`~/.claude`、`~/.codex`） |
| `monitor-profiles` | 外接屏布局与 hyprmoncfg 修复 | 不在本仓（`~/.config/hyprmoncfg/`） |
| `audio-route-mute` | 3.5mm 插拔后静音修复 | 不在本仓（系统） |
| `ssh-lan` | 局域网 SSH / 关密码登录 | 不在本仓（`/etc/ssh`、`ufw`） |
| `nvim-lint` | nvim 的 shellcheck / ruff / shfmt | 不在本仓（`~/.config/nvim`） |
| `boot-repair` | limine / ESP 急救脚本 | 不在本仓（`/boot`、`/etc/default/limine`） |
| `dsh-health` | DSH 每日插件兼容性体检 timer | 不在本仓（`scripts/dsh-health.py` + `bin/dsh-health-daily` + systemd unit） |
| `omarchy-update` | edge 升级、备份与回滚；4.6 的 `dsh-web.service` ExecStart 修复 | 不在本仓（过程脚本）；其中 `dsh-web.service` 结果已收进 `config/systemd/user/` |

注意：`home/.bashrc` 的改动探针（`scripts/machine-changes whisper`）和
`config/omarchy/extensions/omarchy-menu.jsonc` 的 `appearance.theme` action 仍指向 ledger 仓的路径。
新机器如果不按同样的路径克隆 ledger，这两处需要改到自己的脚本或删掉；其它指向 ledger 的
手工步骤同理。

### 3.4 DSH

- DSH 现在是系统包 `deepseek-dsh` 提供的 `/usr/bin/dsh`（`0.3.0-rc.2`），4.6 起不再由
  mise 装；`dsh-web.service` 已改成 `ExecStart=/usr/bin/dsh ...`。
- `dsh/` 复制到 `~/.dsh` 后，在 `~/.dsh/profiles/web` 执行 `pnpm install --frozen-lockfile`；
  `bin/dsh-doctor` 做五项自检（退出码 0/1）。
- 新机器：`dsh` 登录 → `cd ~/.dsh/profiles/web && pnpm install --frozen-lockfile` →
  `bin/dsh-doctor` 全绿。
  可选的每日体检（带 latest/next 前瞻）按 ledger `topics/dsh-health/install.sh` 安装。
- 需要 Gitea/Forgejo 工作区时，额外装 `gt` 1.2.0 并 `gt auth login`；实例、用户名和
  令牌只留在机器上。步骤、tarball 与版本见 [`dsh/README.md`](../../dsh/README.md)。

### 3.5 语音、主题与壁纸

- **voxtype**：`voxtype-bin` + 本仓的 `bin/voxtype-ctl` 与 systemd 单元；`systemctl --user enable
  --now voxtype-idle.timer`。接电走独显 + `large-v3-turbo`、电池走核显 + `small`；
  无独显的机器用 `voxtype-ctl use small`。
- **主题**：`omarchy theme set "Catppuccin"`；选择器只显示 7 个（ledger `omarchy-themes`）。
- **自定义图标**：`config/omarchy/icons/papercraft/` 下四个模板是 Clash 两个入口、
  CUHK VPN 和「高级网络配置」的 Papercraft 覆盖层；颜色用主题角色（`icon_main` / `icon_mark` /
  `icon_body` / `icon_edge` / `icon_shadow` / `icon_paper` / `foreground`），切主题会自动重绘。
  当前图标集是 Papercraft；切到 Arcade / Original 时这些模板不生效。
- **壁纸**：仓自带的那张在 `config/omarchy/backgrounds/catppuccin/`，按需复制；更多壁纸用
  `scripts/wallpapers.sh catppuccin`（从 `omarchy-NTE-wallpaper` 拉取并校验 sha256）。

## 4. 手动手册（按顺序）

1. 装 Omarchy（edge 或发布版，见 §1）。
2. 装额外包：`sudo pacman -S --needed - < profiles/rog-m16-edge/packages.desired.txt`；
   先 `less` 过一遍，去掉 §2.2 标「可跳过」和不适用的硬件包。
3. AUR：`omarchy pkg aur add $(< profiles/rog-m16-edge/packages.aur.txt)`。
4. VS Code 扩展：`xargs -n1 code --install-extension < profiles/rog-m16-edge/snapshot/2026-12-16/vscode-extensions.txt`。
5. 克隆本仓到 `~/omarchy-NTE`；按 §3.1 的四棵树逐文件对比复制需要的文件，不要整树覆盖。
6. 把 `~/.XCompose` 里的 `Your Name` / `you@example.com` 改成自己的，再 `omarchy-restart-xcompose`；
   重设 git 身份 + `gh auth login`。
7. 中文环境：`omarchy language zh-CN`、`omarchy font cjk sc`；CJK 的 fontconfig 已随
   复制 `config/fontconfig/conf.d/` 后生效。需要的话复查 `fcitx5`/Rime。
8. `cd ~/.dsh/profiles/web && pnpm install --frozen-lockfile` → `dsh` 登录 → `bin/dsh-doctor` 全绿；浏览器扩展同步
   `omarchy install browser extensions chromium`（`--check` 可先看差）。
9. WakaTime key → `systemctl --user enable --now dsh-wakatime.timer`。
10. VPN：`cuhk-vpn` 首次输入账号；Clash 放好 `~/.config/mihomo/config.yaml` 后 `clash-vpn on`；
    Clash / CUHK 桌面入口按 §3.2「桌面入口」创建或由 ledger recipe 生成。
11. voxtype：装包、下载模型、enable timer，按机器选模型。
12. 显示器：hyprmoncfg 保存 profile（ledger `monitor-profiles`）。
13. 主题、图标与壁纸：`omarchy theme set "Catppuccin"`；`omarchy-theme-set-icons`；
    `scripts/wallpapers.sh catppuccin`。
14. 系统服务：对照 `profiles/rog-m16-edge/snapshot/2026-12-16/enabled-services.txt` enable 需要的项（4.6 起是 `greetd`，
    `sddm` 不需要；`ssh-tpm-agent` 的两个 socket 由迁移启用；`dsh-health.timer` 按 ledger 装）。
15. 收尾验证：`hyprctl configerrors` 为空、确认没有把仓库占位符或快照身份覆盖到 live、
    `dsh-doctor` 绿、`systemctl --user status dsh-wakatime.timer`、听写 `SUPER+H` 可用、
    两个 Clash 入口与 CUHK 入口图标正确、`omarchy-theme-set-icons` 后四个自定义图标都在。

## 5. 三台机器的差异

| 项 | 这台（ROG M16） | 台式机 | 另一台笔记本 |
|---|---|---|---|
| GPU | NVIDIA RTX 4060 Laptop；`linux-omarchy-nvidia-open` + `nvidia-open` 620.85.02（预编译） | 按实际；有独显才装对应内核模块 | 核显则跳过 NVIDIA 包和 `lib32-nvidia-utils` |
| 内核 | 运行 `linux-omarchy` 7.3.6-18；Arch `linux` 7.3.8 备用 | 按机型/偏好，注意配套 NVIDIA 模块 | 同左 |
| 登录器 | greetd + omarchy-splash | 同左 | 同左 |
| 麦克风/听写 | 独显 + `large-v3-turbo`（接电） | 固定 turbo（无电池） | 核显/CPU → `voxtype-ctl use small` |
| 显示器 | 内屏 + 工位外接（`internal-only` / `txb116-lab`） | 用 hyprmoncfg 新建 profile | 新建内屏 profile |
| 微码 | `intel-ucode` | 按 CPU 换 `amd-ucode` | 按 CPU |
| 电源 | `power-profiles-daemon` | 同左 | 同左 |
| 硬件 quirk | 用 Omarchy 基准里的机型包 | 按机型 | 按机型 |

## 6. 已知坑（换机时先看）

- **没有整树安装脚本，别整棵覆盖**：仓库是 ROG profile 的快照；复制整棵树会覆盖 live 的
  git 身份、`.XCompose`、`mimeapps.list` 等。详见 [`AGENTS.md`](../../AGENTS.md) 顶部警告；
  逐文件对比。
- **git 身份**：仓库里的 `git/config` 没有 `[user]`/`[credential]`，复制后必须重设。
- **`~/.XCompose`**：仓库里身份行是占位符；覆盖现有机器会替换掉真实姓名/邮箱。
- **DSH 4.6 迁移**：DSH 已改成系统包 `deepseek-dsh`；`dsh-web.service` 的 `ExecStart`
  必须是 `/usr/bin/dsh ...`（旧 mise shim 已不存在），升级后跑一次 `bin/dsh-doctor`。
- **自定义图标**：只在 Papercraft 图标集下生效；切到 Arcade / Original 会回退到通用图标，
  再切回 Papercraft 或 `omarchy icons set papercraft` 即可恢复。
- **`mimeapps.list`**：4.6 之后由 Omarchy 改写过（编辑器、浏览器默认项）；本仓存的是当前快照，
  在已配置机器上整棵覆盖会替换现有关联。
- **`/boot` 与 limine**：`/boot` 是 2G ESP，容易满；limine 菜单与 ESP 的急救见 ledger `boot-repair`。
- **音频插拔静音**：3.5mm 插拔后扬声器可能永久静音，见 ledger `topics/audio-route-mute/`。
- **HDR / DP 链路**：外接屏 HDR 切换有已知的链路失败记录，见 ledger `docs/notes/hdr-toggle-dp1-link-failure.md`。
- **`/home` 不在 snapper 快照内**：配置回滚靠 `topics/omarchy-update/backup-config.sh`。
