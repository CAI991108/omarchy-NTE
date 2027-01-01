# dsh/local-plugins

随 `dsh/` 快照分发的本地增强插件。整棵 `dsh/` 复制到 `~/.dsh` 后，profile 里的
`file:../../local-plugins/...` 会指向这里；在仓库内直接 `pnpm install` 也成立。

## dsh-mattpocock-skills-deck-1.9.0-beta.33.gitea.4.tgz

基于官方 `dsh-mattpocock-skills-deck@1.9.0-beta.33` 的本地增强版，新增
Gitea / Forgejo 后端。2,123,001 字节，sha256
`394054a1c65dbc97800ba80663563b09682225851b6119feca6b5bc5244b17cf`。

相对官方版新增：

- Gitea 后端的 issue 读、写、标签、认领、评论、计数、分页、地图、子票、父子/阻塞
  正文标记、权限与当前登录人。
- 执行器 `gt` 优先、`tea` 兜底；需要 Gitea 28+。验证使用 `gt 1.2.0`。
- 自托管 Gitea 的识别：除 URL 文本含 gitea/forgejo 外，也用 `gt auth status`
  里已配置的主机来识别只有 IP/内网域名的实例。
- `getCurrentUser` / `getRepoPermissions` 走 `gt`；`gt issue view` 返回的空
  `blocked_by` 不再覆盖正文里的阻塞标记。
- client 侧补了后端列表、环境检查步骤、初始化提示词与中文 issue-tracker 模板。
- 修了 `deck_map_plan_create` 的读回误报：只把带 `DSH-FORMAT` 的本地票按整文件票
  对待，远端票里的 `DSH-PARENT` 不再要求 `Type:` 行。

## 依赖

`gt` 1.2.0（Gitea CLI）不在本仓库内；需要 Gitea/Forgejo 后端时从
[gitea.com/gitea/cli v1.2.0](https://gitea.com/gitea/cli/releases/tag/v1.2.0) 取
Linux amd64 二进制：

```bash
curl -fLo ~/.local/bin/gt \
  https://gitea.com/gitea/cli/releases/download/v1.2.0/gitea-cli-1.2.0-linux-amd64
chmod 755 ~/.local/bin/gt
gt auth login
```

实例、用户名和令牌留在本机（`~/.config/gitea-cli/` 与系统 keyring），不进仓库。
profile 已用 `file:../../local-plugins/...` 指向本包；整棵 `dsh/` 复制到 `~/.dsh`
后，在该 profile 里跑 `pnpm install --frozen-lockfile`。

上游 PR：<https://github.com/FeatherHunter/dsh-mattpocock-skills-deck/pull/1952>。
PR 合并并发布后，先核对官方版是否包含上述修补，再替换本包；替换前保留 tarball
与 `package.json` / `pnpm-lock.yaml` 备份。

本机验证（2026-12-30，T480s）：DSH `0.3.0-rc.1`、Gitea `28.5.0`、`gt 1.2.0`；
deck 的 issue 创建/读取/标签/评论/关闭/删除、地图骨架读回和 Gitea 环境检查均通过。
ROG 当前的 DSH `0.3.0-rc.2` 未复测。
