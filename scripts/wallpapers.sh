#!/usr/bin/env bash
# Pull wallpapers from omarchy-NTE-wallpaper using its manifest.
#
# This is the only executable helper left in omarchy-NTE. It does not deploy
# config trees; copy the files you want yourself (or use a per-machine private
# recipe). Images are verified by sha256 and installed flat into
# ~/.config/omarchy/backgrounds/<theme>/.
#
# Usage:
#   scripts/wallpapers.sh                  # current Omarchy theme
#   scripts/wallpapers.sh catppuccin       # one theme
#   scripts/wallpapers.sh all              # every theme in the manifest
#   scripts/wallpapers.sh --dry-run [theme|all]
#
# Network is never used by --dry-run, and the password-less base URL can be
# overridden with WALLPAPERS_BASE for local testing.

set -euo pipefail

BASE="${WALLPAPERS_BASE:-https://raw.githubusercontent.com/CAI991108/omarchy-NTE-wallpaper/main}"
DRY_RUN=false
THEME=""

info() { printf '%s\n' "$*"; }
warn() { printf '  ! %s\n' "$*" >&2; }
die()  { printf 'ERROR: %s\n' "$*" >&2; exit 1; }

usage() {
  sed -n '/^# Usage:/,/^# Network/p' "$0" | sed -e 's/^# \{0,1\}//' -e '/^Network/d'
}

while (( $# > 0 )); do
  case "$1" in
    --dry-run) DRY_RUN=true ;;
    -h|--help) usage; exit 0 ;;
    -*) die "未知参数: $1（支持 --dry-run 和 [theme|all]）" ;;
    *)
      [[ -z $THEME ]] || die "只能指定一个主题"
      THEME="$1"
      ;;
  esac
  shift
done

if [[ ${EUID:-$(id -u)} -eq 0 ]]; then
  die "请用当前桌面用户运行，不要用 root"
fi

# Resolve the active Omarchy theme to the lowercase backgrounds/ directory name.
current_theme() {
  local file name
  for file in \
    "$HOME/.config/omarchy/current/theme.name" \
    "$HOME/.local/state/omarchy/current/theme.name" \
    "$HOME/.local/state/omarchy/theme.name"; do
    [[ -f $file ]] || continue
    name="$(sed -e 's/^[[:space:]]*//' -e 's/[[:space:]]*$//' "$file" \
      | tr '[:upper:]' '[:lower:]' | tr ' ' '-')"
    [[ -n $name ]] && { printf '%s\n' "$name"; return 0; }
  done
  if command -v omarchy >/dev/null 2>&1; then
    name="$(omarchy theme current 2>/dev/null | head -n1 \
      | sed -e 's/^[[:space:]]*//' -e 's/[[:space:]]*$//' \
      | tr '[:upper:]' '[:lower:]' | tr ' ' '-')"
    [[ -n $name ]] && { printf '%s\n' "$name"; return 0; }
  fi
  return 1
}

if [[ -n $THEME ]]; then
  if [[ $THEME != all ]]; then
    THEME="$(printf '%s' "$THEME" | tr '[:upper:]' '[:lower:]' | tr ' ' '-')"
  fi
else
  THEME="$(current_theme)" || die "无法确定当前主题；请显式传入主题名或 all"
fi

if $DRY_RUN; then
  info "dry-run: 主题: $THEME"
  info "dry-run: 清单: $BASE/manifests/wallpapers.tsv"
  info "dry-run: 将把匹配图片校验 sha256 后安装到 ~/.config/omarchy/backgrounds/<theme>/"
  info "dry-run: 不联网、不写盘"
  exit 0
fi

command -v curl >/dev/null 2>&1 || die "找不到 curl"
command -v sha256sum >/dev/null 2>&1 || die "找不到 sha256sum"

STAMP="$(date +%s)"
backup_file() {
  local target="$1"
  [[ -e $target || -L $target ]] || return 0
  local backup="$target.bak.$STAMP"
  cp -a --remove-destination "$target" "$backup"
  info "  备份: ${backup/#$HOME/\~}"
}

tmp="$(mktemp -d)"
trap 'rm -rf "$tmp"' EXIT

info "清单: $BASE/manifests/wallpapers.tsv"
info "主题: $THEME"

if ! curl -fsSL --connect-timeout 8 --max-time 20 \
     --retry 3 --retry-delay 1 --retry-all-errors \
     "$BASE/manifests/wallpapers.tsv" -o "$tmp/wallpapers.tsv"; then
  die "清单下载失败: $BASE/manifests/wallpapers.tsv"
fi

installed=0 skipped=0 failed=0 matched=0
while IFS=$'\t' read -r w_theme w_id w_file w_preview w_sha w_bytes w_width w_height w_title w_bundled w_credit w_source; do
  [[ $w_theme == "theme" ]] && continue
  [[ $THEME == all || $w_theme == "$THEME" ]] || continue
  matched=$((matched + 1))

  dest_dir="$HOME/.config/omarchy/backgrounds/$w_theme"
  dest="$dest_dir/$(basename "$w_file")"

  # Already there with the same bytes: idempotent rerun.
  if [[ -f $dest && "$(sha256sum "$dest" | cut -d' ' -f1)" == "$w_sha" ]]; then
    skipped=$((skipped + 1))
    continue
  fi

  # bundled=1 means the image is shipped in omarchy-NTE itself; the repo may
  # store it under a different (spaced) filename, so match on sha256.
  if [[ $w_bundled == 1 && -d $dest_dir ]] \
     && find "$dest_dir" -maxdepth 1 -type f -exec sha256sum {} + 2>/dev/null \
        | awk -v want="$w_sha" '$1 == want { found = 1 } END { exit !found }'; then
    skipped=$((skipped + 1))
    continue
  fi

  tmpfile="$tmp/$(basename "$w_file")"
  if ! curl -fsSL --connect-timeout 8 --max-time 90 \
       --retry 2 --retry-delay 2 --retry-all-errors \
       "$BASE/$w_file" -o "$tmpfile"; then
    warn "下载失败: $w_file"
    failed=$((failed + 1))
    continue
  fi
  if ! printf '%s  %s\n' "$w_sha" "$tmpfile" | sha256sum -c - >/dev/null 2>&1; then
    warn "校验失败: $w_file"
    failed=$((failed + 1))
    continue
  fi

  backup_file "$dest"
  if ! install -Dm0644 "$tmpfile" "$dest"; then
    warn "写入失败: $dest"
    failed=$((failed + 1))
    continue
  fi
  info "  已安装 ${w_title:-$w_id} → backgrounds/$w_theme/$(basename "$w_file")"
  installed=$((installed + 1))
done <"$tmp/wallpapers.tsv"

if (( matched == 0 )); then
  die "清单里没有主题 '$THEME'（可查 $BASE/manifests/wallpapers.tsv）"
fi

info "完成：安装 $installed，跳过 $skipped，失败 $failed"
if (( failed > 0 )); then
  exit 1
fi
if (( installed + skipped > 0 )); then
  case "$(omarchy version 2>/dev/null | head -n1)" in
    4.*) info "切换壁纸：Super+Ctrl+W（Omarchy 4.x）" ;;
    *)   info "切换壁纸：Super+Ctrl+Space（Omarchy 3.8.2）" ;;
  esac
fi
