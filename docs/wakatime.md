# DSH 活动同步到 WakaTime

[`bin/dsh-wakatime`](../bin/dsh-wakatime) 把 DSH 会话里 `write` / `edit` / `read` 的文件操作
折算成 WakaTime 心跳，复用本机 `~/.wakatime.cfg` 的 api_key（与 Neovim、VS Code 共用，
**密钥不入库**）。仓库不提供整树安装；把 `bin/dsh-wakatime` 与
`config/systemd/user/dsh-wakatime.{service,timer}` 按需复制到 `~/.local/bin/` 和
`~/.config/systemd/user/`，`doctor` 通过后再启用 timer（每 2 分钟；需要 `python3` 与 `zstd`）。

## key 的两种形态

按形状自动分流：

| 形态 | 交给谁 | 说明 |
|---|---|---|
| UUID（含 `waka_<uuid>`） | `wakatime-cli` | 插件用的 write-only API Key；沿用它的离线队列与限流 |
| `waka_tok_…` | 脚本直连 `POST /users/current/heartbeats.bulk` | 新的 OAuth 令牌，需要 `write_heartbeats` scope |

`wakatime-cli` 在客户端只认 UUID 格式，带不动令牌，所以 `waka_tok_…` 由脚本自己发。

## 新机器上只差两步

```bash
# 1) 把有写权限的 key 写进 ~/.wakatime.cfg：UUID 形式的 API Key，
#    或带 write_heartbeats scope 的 waka_tok_ 令牌；UUID 路径还需要
#    ~/.wakatime/wakatime-cli（装任意 WakaTime 编辑器插件会自动下载）
# 2) 自检依赖、密钥、会话格式（doctor 会真发一次请求验 key，不只是看配没配）
~/.local/bin/dsh-wakatime doctor
```

## 记什么、不记什么

心跳统一记为 `coding`；文件操作用文件锚点。`bash` / `run_code` **默认不计**，
需要时加 `--include-commands`（以会话目录为锚点，每 2 分钟一条，仅 git 项目）。
项目名优先取 git 仓库名，没有 git 时用会话 `cwd` 目录名兜底。

```bash
dsh-wakatime sync --dry-run     # 预览：只打印将要发送的心跳，不调用 CLI
dsh-wakatime sync --days 7      # 回填最近 7 天（默认只处理今天的会话）
dsh-wakatime status             # 看已处理进度
```

运行时状态在 `~/.local/state/dsh-wakatime/`，不入库。

## 定时器

只在 `dsh-wakatime doctor` 通过后才 `enable` timer，避免没配好 key 的机器每两分钟
失败一次；没通过时按上面的自检补齐，再手动
`systemctl --user enable --now dsh-wakatime.timer`。
