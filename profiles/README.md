# Profiles

`omarchy-NTE` 用 **machine profile** 管理每台机器。Profile 是部署声明，不是 git 分支、
不是快照，也不是私有台账；决定见 [ADR-0005](../docs/adr/0005-machine-profiles-not-branches.md)。

## 当前 profile

| profile | 机器 | Omarchy 通道 | 配置来源 | 换机清单 |
|---|---|---|---|---|
| [rog-m16-edge](rog-m16-edge/profile.md) | ASUS ROG Zephyrus M16 | edge | 当前顶层四棵树 | [new-machine](rog-m16-edge/new-machine.md) |
| [t480s-stable](t480s-stable/profile.md) | Lenovo ThinkPad T480s | stable | 薄 profile；完整配置在私有仓 | [new-machine](t480s-stable/new-machine.md) |

在 [docs/new-machine.md](../docs/new-machine.md) 里先选 profile，再照该 profile 的
`new-machine.md` 走。

## 一个 profile 目录放什么

- `profile.md`：机器与硬件、Omarchy 通道、共享选择、机器专属覆盖与边界。
- `new-machine.md`：换机步骤、包和手工项。
- `packages.desired.txt` / `packages.aur.txt`：**意图**，新机器要安装的包。
- `snapshot/<date>/`：**事实**，某天抓取的包与环境观测；不要拿它当另一台机器的安装清单。
- `assets/`：某台机器专属、可公开的主题或图片素材；目前只有 `t480s-stable` 的 Elyms 素材。

## 规则

- 不加按机器命名的长期分支；`stable` / `edge` 是 profile 的属性。分支只留给 Omarchy
  代际（如 `legacy/3.8`）和短期工作。
- 快照、包版本、白名单、台账与回滚以各机器私有仓为权威；公开 profile 只放可移植、
  已脱敏的内容。密钥、身份、设备序列号、健康日志与会话数据不进本仓。
- 当前顶层四棵树是 `rog-m16-edge` 的配置；`t480s-stable` 是薄 profile。共享配置的模块
  选择逐项写在 profile 与 `new-machine.md` 里；没有机器可读的 modules 清单或应用脚本。
  本仓没有整树安装脚本，配置按文件对比后复制，不要为了另一台机器再造一条分支。
