# 新机器：先选 profile

`omarchy-NTE` 管理多台机器。每台机器是一个 **machine profile**，不是一条 git 分支；
profile 声明与索引在 [`profiles/`](../profiles/README.md)，决定见
[ADR-0005](adr/0005-machine-profiles-not-branches.md)。

本文只写所有 profile 共用的流程。装什么包、选哪些公共配置、哪些只能手工重建，以所选
profile 下的 `new-machine.md` 为准。

## 1. 先选 profile

| profile | 机器 | Omarchy 通道 | 说明 |
|---|---|---|---|
| [`rog-m16-edge`](../profiles/rog-m16-edge/profile.md) | ASUS ROG Zephyrus M16 | edge | 当前顶层四棵树与 `install.sh` 描述的就是它 |
| [`t480s-stable`](../profiles/t480s-stable/profile.md) | Lenovo ThinkPad T480s | stable | 薄 profile；完整配置在私有仓 |

当前仓库顶层的 `config/`、`dsh/`、`bin/`、`home/` **只描述 ROG profile**；不要把整份四棵树
部署到 T480s。T480s 的完整配置、台账与回滚记录在私有仓
`CAI991108/Lenovo-ThinkPad-T480s-workspace`，本仓只放可移植的公共选择与包基线。

`stable` / `edge` 是 profile 的属性，不是分支。只有像 3.8 → 4.0 这种配置面整体替换，才按
[ADR-0002](adr/0002-omarchy-4-cut.md) / [ADR-0003](adr/0003-keep-a-3-8-line.md) 开新一代的线。

## 2. 装 Omarchy

按所选 profile 的通道安装 Omarchy（当前 ROG 是 edge，T480s 是 stable）。profile 的
`snapshot/<date>/environment.txt` 记录抓取时的版本，用来核对差异；它不是冻结版本的目标。

## 3. 装包：desired 是目标，snapshot 是证据

每个 profile 有两类清单，**不要混用**：

| 文件 | 含义 | 用途 |
|---|---|---|
| `packages.desired.txt`、`packages.aur.txt` | 期望装什么 | 新机器的安装目标；用 `--needed`，按 profile 说明删除可跳过项 |
| `snapshot/<date>/` | 某台机器某天的观测 | 核对差异、追溯当时装了什么；不作为另一台机器的安装清单 |

`environment.txt`、`enabled-services.txt`、`pacman-explicit.txt` 等属于 snapshot。ROG 的
`pacman-explicit.txt` 包含 Omarchy 基准包，T480s 的 desired 清单则是在 stable 基准之上筛过的；
两者都只是各自 profile 的事实或意图。

## 4. 部署配置

- **ROG profile**：顶层的四棵树由 `install.sh` 部署（先 `--dry-run`，见
  [install.md](install.md)）。
- **T480s profile**：不要用顶层的 ROG 树；按
  [`profiles/t480s-stable/new-machine.md`](../profiles/t480s-stable/new-machine.md) 与私有仓
  的 `topics/` 重建。
- 共享配置的模块化抽取与 `install.sh` 的 profile 选择尚未完成；不要为了另一台机器新开
  长期分支，也不要新增第二套部署机制。

## 5. 手工项与边界

密钥、身份、设备序列号、健康日志、会话数据、订阅与机器台账永不进入公开 profile；它们留在
各机器私有仓或本机。每台机器的具体手工项写在该 profile 的 `new-machine.md` 和私有仓台账里。

## 6. 收尾

- `hyprctl configerrors` 为空；DSH 相关按 profile 的 `bin/dsh-doctor` 自检；
- 在私有仓跑 `scripts/machine-changes status`，确认 `✓ 与基线一致` 且台账无待填；
- 对照 profile 的 snapshot 确认版本/服务差异，而不是直接照抄另一台机器。
