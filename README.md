# omarchy-NTE

**Catppuccin 主题 + 异环娜娜莉壁纸的 Omarchy 桌面配置**
> —— themes、输入法、窗口管理器、终端，外加 DSH 皮肤与机器 profile。

[![Arch Linux](https://img.shields.io/badge/Arch_Linux-1793D1?logo=arch-linux&logoColor=white)](https://archlinux.org/)
[![Hyprland](https://img.shields.io/badge/Hyprland-Wayland-58E1FF?logo=hyprland&logoColor=white)](https://hypr.land/)
[![Omarchy](https://img.shields.io/badge/Omarchy-4.6-blue?logo=omarchy&logoColor=white)](https://omarchy.org/)
[![License](https://img.shields.io/badge/license-MIT-green)](#license)

[![DSH](https://img.shields.io/badge/DSH-0.3.0--rc.2-4D6BFE?logo=deepseek&logoColor=white)](https://github.com/deepseek-ai/deepseek-harness)
[![Catppuccin](https://img.shields.io/badge/Catppuccin-Mocha-cba6f7?labelColor=1e1e2e)](https://catppuccin.com/)
[![fcitx5](https://img.shields.io/badge/fcitx5-5.1.25-2E7D9A)](https://fcitx-im.org/)
[![Neovim](https://img.shields.io/badge/Neovim-LazyVim-57A143?logo=neovim&logoColor=white)](https://www.lazyvim.org/)

<p align="center">
  <img src="assets/hero.webp" alt="大肥鱼 おまかせ —— Omarchy + DSH 配置美化" width="100%">
</p>

---

## 主题配置一览

| 内容 | 位置 |
|---|---|
| Hyprland / 终端 / 其它桌面配置 | `config/hypr/`、`config/foot/` 等 |
| **Quickshell（bar / 通知 / 空闲）** | `config/omarchy/shell.json` |
| **输入法（fcitx5）** | `config/fcitx5/` |
| **自定义图标（Clash / CUHK VPN / 高级网络配置）** | `config/omarchy/icons/papercraft/` |
| Omarchy branding、壁纸 | `config/omarchy/branding/`、`config/omarchy/backgrounds/` |
| **Elyms 主题与图片（仅 T480s）** | [`profiles/t480s-stable/assets/elyms/`](profiles/t480s-stable/assets/elyms/) |
| **壁纸画廊（预览 / 下载 / 更多主题）** | <https://cai991108.github.io/omarchy-NTE-wallpaper/> |
| **DSH（AI 界面）profile 与本地插件** | `dsh/` |
| 本地脚本、顶层 dotfiles | `bin/`、`home/` |
| 机器 profile、包清单与换机清单 | [`profiles/`](profiles/README.md)、[`docs/new-machine.md`](docs/new-machine.md) |
| 额外壁纸拉取（可选） | [`scripts/wallpapers.sh`](scripts/wallpapers.sh) |

---

## DSH 特制主题皮肤

- Hyprland是 `Catppuccin` + `娜娜莉`，DSH端是`像素星野` + `蓝色大肥鱼`。
- `dsh/` 内含 `web` profile：插件（像素封面、推理滑轨）加六个第三方包；其中
  `dsh-mattpocock-skills-deck` 用随包的 Gitea/Forgejo 增强版（`dsh/local-plugins/`）。

<p align="center">
  <img src="assets/dsh/cover-a.webp" alt="DSH 新会话：像素星野、蓝色大肥鱼、哦鲸鲸徽章" width="100%">
</p>

>「蓝色大肥鱼」、像素星野、「哦鲸鲸…」、神鲸四档推理滑轨

### 轻量、足够有趣的组件

| Feature | 来自 | 怎么做的 |
|---|---|---|
| **蓝色大肥鱼** | `dsh-brand-cover`（本地） | 1 KB 的 WebP 内联成 data URI：侧栏 24px 标记 + hero 2.2× 圆形头像，7s 漂浮 + 蓝色辉光，`prefers-reduced-motion` 下静止 |
| **哦鲸鲸…** | `dsh-brand-cover`（本地） | 官方预览徽章先 `font-size:0` 再挂 `::after` 文案，不改布局、不抢 locale 命名空间 |
| **打字机标题** | `omaseek-pixel` | 三句之一逐字 `steps()` 裁切显示，光标跟着走，停笔后继续闪 |
| **像素星野 hero** | `omaseek-pixel` | 纯 CSS 的像素边框、星点与像素图形，颜色全部走主题 token |
| **四档推理滑轨** | `dsh-effort-slider`（本地） | 替换模型卡片的「推理等级」菜单：拖动换档、扫光 + 星点两层 `transform` 动画、键盘可聚焦 |
| **Omarchy 配色** | `omaseek-themes` | 把 omarchy.org 首页的 22 套配色逐套移植成 DSH 的 32 个 design token |
| **侧栏小玩意** | `omaseek-music`、`dsh-cost-meter` | 常驻音乐卡片；今日花费、余额与峰谷价倒计时 |
| **右侧栏与 skills** | `dsh-better-sidebar`、`dsh-mattpocock-skills-deck`（Gitea 增强版） | 文件树、编辑器、任务、侧边对话收进右栏；ISSUE 与 map 管理，支持 GitHub / GitLab / Gitea |

<p align="center">
  <img src="assets/dsh/fish.webp" alt="像素大肥鱼头像" width="53">
  &nbsp;&nbsp;&nbsp;
  <img src="assets/dsh/brand.webp" alt="蓝色大肥鱼品牌标识与版本号" width="242">
  &nbsp;&nbsp;&nbsp;
  <img src="assets/dsh/badge.webp" alt="哦鲸鲸… 预览徽章" width="150">
</p>

<p align="center">
  <img src="assets/dsh/slider.webp" alt="四档推理滑轨：模型卡片里的模型与推理等级" width="350">
</p>

<p align="center">
  <img src="assets/dsh/typing.webp" alt="三句轮播的打字机标题" width="620">
</p>

<p align="center">
  <img src="assets/dsh/themes.webp" alt="OmaThemes：22 套 Omarchy 配色" width="720">
</p>

<p align="center">
  <img src="assets/dsh/cards.webp" alt="侧栏音乐卡片与今日费用" width="760">
</p>

<p align="center">
  <img src="assets/dsh/right-sidebar.webp" alt="右侧栏：文件、Git、终端、任务、侧边对话、MattSkills" width="100%">
</p>

### 复现

`dsh/` 与 `~/.dsh` 一一对应。仓库不提供整树安装；把需要的 `dsh/` 文件复制到 `~/.dsh`
后，在 profile 里手动安装依赖：

```bash
cd ~/.dsh/profiles/web && pnpm install --frozen-lockfile
```

版本、锁文件、补丁与 `Super + D` 的静默启动，细节见 [`dsh/README.md`](dsh/README.md)。

### DSH 活动同步到 WakaTime（可选）

[`bin/dsh-wakatime`](bin/dsh-wakatime) 把 DSH 会话里 `write` / `edit` / `read` 的文件操作
折算成 WakaTime 心跳，复用本机 `~/.wakatime.cfg` 的 api_key（**密钥不入库**）。

装法、两种 key 形态、`doctor` 自检与定时器见 [`docs/wakatime.md`](docs/wakatime.md)。

---

## 取用方式 —— 没有整树安装器

> 3.8.2 的配置长期维护在分支 [`legacy/3.8`](https://github.com/CAI991108/omarchy-NTE/tree/legacy/3.8)（tag `omarchy-3.8.2` 是断代当天的快照）；迁移说明见 [`docs/omarchy-4.md`](docs/omarchy-4.md)。

本仓是配置和 machine profile 的来源，不提供整树安装脚本。先看
[`profiles/README.md`](profiles/README.md) 选 profile，再按
[`docs/new-machine.md`](docs/new-machine.md) 与所选 profile 的 `new-machine.md` 准备；
文件按需要对比后复制，**不要整棵覆盖 `~/.config`**。额外壁纸用
`scripts/wallpapers.sh [theme|all]`（先 `--dry-run`）。

```bash
git clone https://github.com/CAI991108/omarchy-NTE.git ~/omarchy-NTE
cd ~/omarchy-NTE
# 本仓没有整树安装脚本；按 profiles/ 与 docs/new-machine.md 取用
```

当前顶层的四棵树是 [`rog-m16-edge`](profiles/rog-m16-edge/profile.md) profile；另一台
ThinkPad T480s 是 [`t480s-stable`](profiles/t480s-stable/profile.md) 薄 profile，完整配置
在它的私有仓。T480s 专属的 Elyms 主题、壁纸、About 图标和 chibi 源图在
[`profiles/t480s-stable/assets/elyms/`](profiles/t480s-stable/assets/elyms/)，不属于 ROG
四棵树。profile 索引见 [`profiles/README.md`](profiles/README.md)。

> ⚠️ **当前四棵树是 ROG profile 的快照。** 不要在已配置的机器上整棵覆盖
> `~/.config`、`~/.dsh`、`~/.local/bin` 或家目录点文件：那会把 `git/config` 的
> `[user]` / `[credential]`、`mimeapps.list`、`~/.XCompose` 等写回快照值。
> 逐文件对比后再复制；边界见 [`AGENTS.md`](AGENTS.md)。

---

## Star History

[![Star History Chart](https://api.star-history.com/svg?repos=CAI991108/omarchy-NTE&type=Date)](https://star-history.com/#CAI991108/omarchy-NTE&Date)

---

## License

配置文件部分可随意取用（MIT）。`dsh/` 里的第三方 bundle 沿用各自上游的许可证。
`profiles/t480s-stable/assets/elyms/` 的 Elyms 图片和角色素材归原权利人，不随配置部分的
MIT 声明重新授权。
