# rog-m16-edge

ASUS ROG Zephyrus M16 · Omarchy edge。当前 `main` 顶层的四棵树（`config/`、`dsh/`、
`bin/`、`home/`）描述的就是这个 profile。

| 项 | 值 |
|---|---|
| 机器 | ASUS ROG Zephyrus M16 |
| Omarchy | edge `4.6.0.r9220.g71f8737-1` |
| 内核 | `linux-omarchy` `7.3.6-18`；另装 Arch `linux` `7.3.8` 备用 |
| 硬件 | NVIDIA RTX 4060 Laptop（`nvidia-open` 620.85.02 预编译模块） |
| 文件系统 / 启动 | btrfs + limine + snapper |
| 会话 | greetd + omarchy-splash + Hyprland 0.57.2 + Quickshell 0.3.2 |
| 输入法 | fcitx5 5.1.25 + Rime |
| 语音 | voxtype |
| 主题 / 终端 | Catppuccin；foot |
| AUR（4 个） | `hyprmoncfg-bin`、`mihomo-bin`、`metacubexd-bin`、`pokemon-colorscripts-git` |

## 取用与边界

- 配置：仓库顶层四棵树是配置来源；没有整树安装，按文件对比后取用。ROG 专属内容包括
  NVIDIA / limine / SSH TPM、Rime、voxtype、hyprmoncfg、显示器 profile 等；这些不要
  带到 T480s。
- 包：安装清单是 [`packages.desired.txt`](packages.desired.txt) 与
  [`packages.aur.txt`](packages.aur.txt)；[`snapshot/2026-12-16/`](snapshot/2026-12-16/environment.txt)
  是抓取时的观测事实，不是安装目标。desired 清单来自本 profile 核对过的额外包分组，
  不是把 222 个显式包快照原样当安装清单。
- 换机清单：[`new-machine.md`](new-machine.md)。
- 私有台账：`CAI991108/ROG-Zephyrus-M16-workspace`，记录为什么改、怎么回滚、怎么验证。
- 共享配置的选择写在本 profile 与 `new-machine.md` 里；当前四棵树是本 profile 的配置
  来源。共享/私有 secrets、主机身份和机器台账永远不进本仓。
