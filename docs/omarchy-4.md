# Omarchy 4.0：配置面、抓取方法与坑

这份文档记录 `main` 为什么长成现在这样。它面向两件事：**(a)** 下次在这台机器上改配置时，判断一个文件该不该进仓库；**(b)** 下一代 Omarchy 断代时，照着重做一遍抓取。

> **渠道前缀**：本机跑的是 `omarchy-dev` 的 `quattro` 开发分支（4.0 断代时 `4.0.0.r7442.gbda3aaf-1`；2026-12-16 更新到 `4.6.0.r9220.g71f8737-1`），不是发布版。当时最新发布是 `v4.0.6`（2026-10-19），两者已经 diverge，凡是只在 `quattro` 上的行为，下文都会显式标注。**别把「开发分支上成立」当成「发布版也成立」。**

配套决定见 [`docs/adr/0002-omarchy-4-cut.md`](adr/0002-omarchy-4-cut.md)。

## 1. 4.0 换了什么

| 3.8.2 | 4.0 |
|---|---|
| `~/.config/hypr/*.conf` | `~/.config/hypr/*.lua`（`hl.config` / `o.bind` / `o.window`） |
| waybar | Quickshell 的 bar：`~/.config/omarchy/shell.json` 的 `bar.layout` |
| mako | Quickshell 的通知服务（`omarchy.notifications`），`shell.json` 里配 |
| walker | Quickshell menu（`SUPER + SPACE` = `{ menu = "root" }`）+ `extensions/omarchy-menu.jsonc` |
| hypridle / hyprlock | **应用已删**，空闲行为在 `shell.json` 的 `idle.{screensaver,lock}` |
| `~/.config/omarchy/current/` | `~/.local/state/omarchy/current/`（主题、背景指针都在这里） |
| fcitx5 主题靠自定义钩子 | `quattro` 上由 `omarchy-theme-set-fcitx5` 内置生成 `~/.local/share/fcitx5/themes/omarchy`；**`v4.0.6` 正式版里这个脚本仍是 404**，发布版用户仍需自己的做法 |
| 官方 systemd 单元在 `~/.config/systemd/user` | 装在 `/usr/lib/systemd/user`；`~/.config/...` 只放用户自己的单元和 `.wants` 链接 |

`hyprsunset.conf` 和 `xdph.conf` 仍然是 `.conf`，但它们由 hyprsunset / portal 读，不归 Hyprland。Hyprland 0.57 的 `hyprland.log` 里能看到实际入口：

```
[Config::initConfigManager] [cfg] Regular config at /home/<user>/.config/hypr/hyprland.lua
```

## 2. 抓取方法（下次断代照做）

判据（也写在 `AGENTS.md`）：**与 `$OMARCHY_PATH/config/<同路径>` 有差异，或没有模板但我维护**。第三步的核对清单比判据本身更重要——它能抓出「机器上改过、但和模板恰好一样」的东西。

**节奏**：2026-11-16 已按 [ADR-0004](adr/0004-defer-capture-to-2026-11-14.md) 做完一次全量抓取（票 #16）：`config/`、`dsh/`、`bin/` 按机器重抓，`profiles/rog-m16-edge/snapshot/` 一并重抓。2026-12-16 在 4.6 更新后又做了一次补抓（见 §9），下一次是下一代断代时（[ADR-0002](adr/0002-omarchy-4-cut.md) 的 5.x 判据）。**部署仍暂停（A1）**：仓库里刻意保留、机器上还没有的文件（`config/lazydocker/config.yml`、`bin/dsh-doctor`）不会因为抓取而下发。

```bash
# 1. 候选：机器上有、模板里没有，或内容不同
diff -rq "$HOME/.config" "${OMARCHY_PATH:-/usr/share/omarchy}/config" | head -50

# 2. 筛：删掉应用自己管理的运行时状态
#    （fcitx5 的 cached_layouts、user-dirs.*、mimeapps 里的自动条目、*.sock、
#     node_modules、浏览器 profile）

# 3. 核对：拿上一代的树逐项过，防止漏掉「模板里也有、但我依赖它」的东西
git ls-tree -r --name-only omarchy-3.8.2 -- config | \
  while read -r f; do printf '%s: ' "$f"; \
    [[ -e $HOME/${f#config/} ]] && echo present || echo MISSING; done | grep MISSING
```

第 3 步这一步在 4.0 抓取时抓出了两样光看 diff 会漏的东西：终端字体的不一致（机器上是 4.0 默认的 `JetBrainsMono`，仓库里是 3.8.2 时的 `CaskaydiaMono`，**原因未查清**——本机没留下 `omarchy-upgrade-to-quattro` 的迁移痕迹；仓库侧已在票 #5 改回 `JetBrainsMono Nerd Font`，别再抓回去），以及 `fontconfig/fonts.conf`（模板没有、机器上也没有，但仓库里它是 3.8 时代的字体替换）。2026-12-16 抓取裁决：删掉这个仓库独有文件；机器实际用的是 `~/.config/fontconfig/conf.d/50-omarchy-input-method.conf` 和 `64-omarchycn-cjk.conf`，现在两个都进仓库。

**不要抓**：`git/config`（live 里有 `[user]` / `[credential]`，公开仓库会泄露身份；仓库版是刻意剥掉这两段的）、`monitors.lua`（分辨率/缩放是机器属性）、模板自带的 `hyprland.lua`/`input.lua`/`looknfeel.lua`/`autostart.lua`、`extensions/omarchy-menu.jsonc`（与默认一致时）。

家目录点文件（`~/.bashrc`、`~/.bash_profile`、`~/.XCompose`）放在 `home/` 树；`~/.XCompose` 的身份行必须用占位符，真实姓名/邮箱只留本机（见 `AGENTS.md`）。

## 3. `.conf` → `.lua` 对照

| 旧 | 新 |
|---|---|
| `source = …` | `dofile(...)` / `require("hypr.x")` |
| `bindd = SUPER, X, Desc, exec, cmd` | `o.bind("SUPER + X", "Desc", "cmd")` |
| `unbind = SUPER, X` | `hl.unbind("SUPER + X")` |
| `monitor = …`, `env = …` | `hl.monitor{...}` / `hl.config({monitor = ...})` / `hl.env` |
| `input { … }` | `hl.config({ input = { ... } })` |
| `windowrule = …` | `o.window("class", { ... })` |
| `exec-once = …` | `o.launch_on_start("...")` |
| 声明式绑定 | `{ launch = "cmd" }`、`{ webapp = "https://…" }`、`{ tui = "…" }`、`{ menu = "root" }` |

`envs.conf` **没有对应文件**：个人环境变量写进 `hyprland.lua` 的 `hl.env`。

## 4. 钩子

机制没变：`~/.config/omarchy/hooks/<event>/` 放可执行文件，`<event>.d/*` 逐个 `bash` 执行。事件有六个：`battery-low`、`font-set`、`post-boot`、`post-update`、`pre-refresh-pacman`、`theme-set`。

装钩子**用官方命令**，不要手抄（它会 `chmod 755` 并放对目录）：

```bash
omarchy hook install theme-set path/to/hook
```

`theme-set` 的 fcitx5 上色在 `quattro` 上已经内置（发布版 `v4.0.6` 还没有），所以本仓库不再自带任何钩子；用正式版的机器需要自己上色。

## 5. 主题与状态路径

- 覆盖层仍然是 `~/.config/omarchy/themes/<slug>/`：`omarchy theme set` 先把官方主题复制到 `next-theme`，再把用户目录覆盖上去。`colors.toml`、`shell.toml`、`backgrounds/`、`fcitx5-theme.conf` 这些按名字被消费。
- 当前主题的产物在 **`~/.local/state/omarchy/current/theme/`**。仓库里唯一跟随主题的软链（btop）指向这里。
- 壁纸仍从 `~/.config/omarchy/backgrounds/<slug>/` 找（用户目录）；主题自带的在 `~/.local/state/omarchy/current/theme/backgrounds/`，切换器两个目录都扫。
- 当前背景指针在 **`~/.local/state/omarchy/current/background`**（3.8.2 在 `~/.config/omarchy/current/background`）。`install.sh` 的「壁纸链接检查」按这两个路径依次找；只认 3.8 那条会在 4.0 上永远显示「尚不存在」。

## 6. 三个会咬人的地方

1. **`omarchy-refresh-config` 仍然是 `cp -f`，会穿透软链**（4.0 的 `/usr/bin/omarchy-refresh-config:31-33` 逐行确认过：没有 `--remove-destination`、没有 `-P`）。所以本仓库部署的是**副本**而不是软链——否则一次 refresh 就把仓库里的文件改掉。
2. **`omarchy refresh shell` 会重置 bar 布局**：它先 `omarchy-refresh-config omarchy/shell.json`（这一步**会**留下 `shell.json.bak.<epoch>`），再 `omarchy-bar defaults` 把 `shell.json` 重写掉。所以定制**可以**从备份里捞回来，但别把「有备份」理解成「什么都没丢」。
3. **`omarchy refresh hyprland` 对 `~/.local/state/omarchy/toggles/flags.lua` 不备份**（其余七个文件有 `.bak.<epoch>`）。

## 7. DSH 静默启动

`SUPER + D` → `~/.local/bin/dsh-web-open` → 没有服务就 `systemctl --user start dsh-web` → 开 Chromium 应用窗口。

- 单元：[`config/systemd/user/dsh-web.service`](../config/systemd/user/dsh-web.service)，`--no-open`，日志追加到 `~/.local/state/dsh-web/server.log`
- 启动器：[`bin/dsh-web-open`](../bin/dsh-web-open)；窗口已存在则聚焦（优先应用窗口，其次浏览器标签页）
- 开机自启是**可选**的：`systemctl --user enable dsh-web.service`
- 浏览器信任是**按次 token**：每次启动 `dsh web` 都会打印新的 `?token=…`，启动器从日志里取最新一条
- **升级 dsh 之后跑一次 [`bin/dsh-doctor`](../bin/dsh-doctor)**（只读）：它把 profile 组合一遍，逐项报 ✓/✗——bundle 解析、`@local` 链接、patch 落点、第三方 bundle 版本对锁、dsh 兼容性。这类失效不让 dsh 报错（退出码仍是 0，坏消息只在 stderr），所以别拿「能启动」当健康。

## 8. 部署后怎么验

```bash
./install.sh --dry-run              # 期望：只剩刻意的差异（git identity、终端的 OSC52/按键等）
bin/dsh-doctor                      # 期望：全绿（先跑过 ./install.sh --dsh-deps 或 pnpm install；-v 看每个 bundle 的版本与 engines.dsh）
hyprctl reload && hyprctl configerrors
omarchy restart terminal
omarchy restart shell
```

## 9. 2026-12-16：更新到 4.6.0.r9220 之后的现状

这次是 `omarchy update` 的滚动更新，不是换代：`config/` 仍是 `~/.config`、主题状态仍在
`~/.local/state/omarchy/current/`、Hyprland 仍读 Lua，§1 的模型不变。更新落到本机的内容：

- `omarchy-dev` / `omarchy-settings-dev`：`4.0.0.r8269.g94a8c3c-1` → `4.6.0.r9220.g71f8737-1`；
  136 条迁移、314 个包。中途先卡在 `dotnet-runtime` 11 与 pinta 的 `dotnet-runtime-10.0`
  （装版本化包解决），又卡在 `qt6-speech` 的 `.sig` 镜像超时（重跑解决）；每次失败留下的
  `/boot` 快照已清理。完整过程、快照与回滚在 ledger `topics/omarchy-update/`。
- **内核 / NVIDIA**：运行中的是 `linux-omarchy 7.3.6-18`；NVIDIA 升级到 620.85.02，并从
  `nvidia-open-dkms` 换成预编译的 `linux-omarchy-nvidia-open` + `nvidia-open`。
  Arch `linux 7.3.8` 仍装着，作为备用。
- **会话**：sddm → greetd（自动登录保留），Plymouth → omarchy-splash；sddm 还在包里但已
  disabled。zram 改为 `min(ram/2, 16G)`、`fstab` 加 `noatime,compress=zstd:1`、
  `nsswitch.conf` 换成 resolve/mdns 版——这些是 Omarchy 管理的系统文件，本仓不收。
- **DSH**：迁移 `1795441383` 把它从 mise 改为系统包 `deepseek-dsh`（`/usr/bin/dsh`，本机
  `0.3.0-rc.2`）。`dsh-web.service` 的 `ExecStart` 随之从 mise shim 改成 `/usr/bin/dsh`，
  否则服务会 203/EXEC 循环；本仓的 unit 还合并了远端的日志目录修复（`/bin/sh -c
  'mkdir -p ... && exec /usr/bin/dsh ...'`），新机器首次启动不会因为嵌套日志目录不存在而卡
  在 209/STDOUT。
- **agent CLI**：`claude-code`、`kimi-code`、`openai-codex`、`github-cli` 改为系统包；
  `bin/kimi`（mise wrapper）已删。Chromium 的 shipped 扩展多了 `whatsapp-slim`，native host
  的 `allowed_origins` 也变了；本仓 `chromium-flags.conf` 已同步，更新后复查
  `omarchy install browser extensions --check chromium`。
- **本次补抓进仓库的配置**（除上面这些）：`config/omarchy/shell.json`（dock 隐藏、
  `omarchy.mv7plus` 组件）、`config/mimeapps.list`（4.0 迁移写出的编辑器/浏览器默认）、
  `config/mise/config.toml`（node 26.13.1）、`config/omarchy/language` /
  `defaults/dictation`、`config/fontconfig/conf.d/`（CJK 回退，取代旧的
  `fontconfig/fonts.conf`）、`config/systemd/user/hyprmoncfgd.service.d/`（11-18 的
  `XDG_CONFIG_HOME` 修复）、`config/systemd/user/ssh-tpm-agent.service.d/` 与
  `config/environment.d/95-ssh-tpm-agent.conf`（4.6 的 SSH agent 迁移）、
  `config/uwsm/env.d/50-omarchy-language`、`config/omarchy/shell.toml`，以及新的
  Papercraft 自定义图标（`config/omarchy/icons/papercraft/`：Clash 两个、CUHK VPN、
  高级网络配置）。`profiles/rog-m16-edge/snapshot/2026-12-16/` 也在同一次补抓里更新。
- **没有进本仓的**：`~/.config/mihomo/config.yaml`（密钥）、git 身份、机器相关的
  `hypr/monitors.lua` 与 hyprmoncfg profiles、自定义主题的大体积壁纸/视频、DSH 每日体检
  （ledger `topics/dsh-health/`）、桌面入口 `.desktop` 文件本身
  （`profiles/rog-m16-edge/new-machine.md` 给了完整内容，可手工创建）。

这次补抓只更新快照和文档，没有在这台机器上部署；下次换代（5.x）时仍照 §2 的抓取方法走。
