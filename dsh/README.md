# DSH 配置（AI 界面）

`~/.dsh` 是 DeepSeek Harness（DSH）的配置根。这里保存的是本机正在用的
**web profile** 和两个**本地插件**，用于在新机器上还原同一套界面。

## 目录布局

布局刻意与 `~/.dsh` **一一对应**，这样 `package.json` 里的相对
`link:../../plugins/...` 在「仓库内」和「部署后」两种位置都指向同一处：

```
dsh/
├── profiles/web/            # → 部署到 ~/.dsh/profiles/web
│   ├── cordis.yml           # profile 根（空数组，实际由 patch 层组成）
│   ├── cordis.patch.yml     # 你的 patch 层：UI、权限预设、默认模型等
│   ├── package.json         # 插件清单；本地插件用相对 link:
│   ├── pnpm-workspace.yaml  # patchedDependencies + 版本豁免
│   ├── pnpm-lock.yaml       # 锁文件（保证依赖版本可复现）
│   └── patches/             # 对第三方包的补丁
└── plugins/                 # → 部署到 ~/.dsh/plugins
    ├── dsh-brand-cover/
    └── dsh-effort-slider/
```

## 与真实的 `~/.dsh` 的差别

| 内容 | 处理 |
|---|---|
| `node_modules/` | **不跟踪**（体积大、可由锁文件重建） |
| `.plugin-manager/` | **不跟踪**（运行时状态） |
| `link:` 依赖 | 已从绝对路径 `/home/<用户>/.dsh/...` 改为 **相对路径** `../../plugins/...` |

## 部署

`install.sh` 会自动把 `profiles/web/` 与 `plugins/` 复制到对应位置（先备份）。
依赖默认不装（默认部署不联网）；要一并装好，部署时加 `--dsh-deps`：

```bash
./install.sh --dsh-deps
```

它在部署完成后于 `~/.dsh/profiles/web` 跑 `pnpm install --frozen-lockfile`；
`--dry-run --dsh-deps` 只打印命令，不联网、不写盘。

> 这是本脚本除壁纸外唯一的联网步骤，且只在显式传 flag 时发生。没带 flag 时手动补一次：
> `cd ~/.dsh/profiles/web && pnpm install`。

## 复现要点

- **版本**：本机跑 DSH `0.3.0-rc.2`（系统包 `deepseek-dsh`，`/usr/bin/dsh`）；第三方插件按精确版本钉在 `package.json` / `pnpm-lock.yaml`
  （`dsh-better-sidebar 0.35.1`、`dsh-cost-meter 1.9.116`、`dsh-mattpocock-skills-deck 1.9.0-beta.33`、
  `omaseek-pixel 0.2.2`、`omaseek-themes 0.3.3`）。两个本地插件声明 `engines.dsh >=0.3.0-rc.1 <0.4.0`；
  patch 层引用的 id（`ui-chat`、`ui-theme`、`permission`…）全部存在。
- **升级注意**：DSH 一换版本，声明跟不上的第三方插件会被 `dsh: skipping profile bundle` 静默跳过，
  跑 `bin/dsh-doctor` 能看见；但**客户端 API 变化它看不到**——0.3 移除了
  `remote.session.modelCatalog()`，`dsh-effort-slider` 因此整块模型位失效（目录永远加载失败），
  现已迁到和 `/model` 弹窗共用的 `ctx.modelDirectories`；以后升 DSH 记得在浏览器里目测两个本地插件。
- **路径相对**：两个本地插件用 `link:../../plugins/...`，在仓库内和部署到 `~/.dsh` 都成立。
- **依赖可复现**：`pnpm-lock.yaml` 锁住整棵依赖树。锁文件与当前 pnpm 配置不匹配
  （`ERR_PNPM_LOCKFILE_CONFIG_MISMATCH`）时回落到 `--no-frozen-lockfile` 并明确警告：
  锁文件被规范化，包版本未变。
- **一个补丁**：`patches/omaseek-pixel@0.2.2.patch` 由 `pnpm-workspace.yaml` 的
  `patchedDependencies` 应用。
- **Windows 桌面版同样可用**：profile 名从 `web` 换成 `desktop`、装一次依赖即可——
  这些插件都是纯客户端模块，不依赖 Linux 桌面组件。

## 静默启动

`config/systemd/user/dsh-web.service` 把 `dsh web --no-open` 交给 systemd 用户管理器，
`bin/dsh-web-open` 负责「没起就起、起了就开窗口」，`SUPER + D` 绑的是后者。
终端窗口在这一路上不存在。

Omarchy 4.6 把 DSH 从 mise 工具改成系统包 `deepseek-dsh`（提供 `/usr/bin/dsh`），
`dsh-web.service` 的 `ExecStart` 随之改成 `/usr/bin/dsh web --no-open --port 3080`；
升级 DSH 走 `omarchy update` / pacman，不用改单元文件。更新后若服务 203/EXEC，先看
`ExecStart` 是不是还指着 `~/.local/share/mise/shims/dsh`（ledger `topics/omarchy-update/fix-dsh-web-execstart.sh`）。
URL 带一次性 browser-trust token，写在 `~/.local/state/dsh-web/server.log` 里给启动器读。

**升级完跑一次 [`bin/dsh-doctor`](../bin/dsh-doctor)**（只读，`-v` 展开明细）：
它把 profile 组合一遍，逐项报 bundle 解析、`@local` 链接、patch 落点、第三方 bundle
版本对锁、dsh 兼容性；红的那项会点名。这类失效不会让 dsh 报错——升级把 bundle 判成
不兼容时，dsh 只是静默跳过它继续启动。

## 换机器时要留意

- **模型 provider**：`cordis.patch.yml` 里默认 `deepseek-account`（登录态）。
  若改用 API key，把它换成 `deepseek-official`，否则新会话取不到模型。
- `install.sh` 会部署单元文件，但**不会自动 enable**；要不要开机自启由你决定：
  `systemctl --user enable dsh-web.service`。
- 本目录记录的是**界面配置**，与 `config/`（桌面配置）互不影响。
