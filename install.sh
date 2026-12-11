#!/usr/bin/env bash
# Compatible with macOS system Bash 3.2.
set -e
umask 077

repo=$(cd "$(dirname "$0")" && pwd -P)
config=${XDG_CONFIG_HOME:-"$HOME/.config"}
case $(uname -s) in
  Darwin)
    platform=macOS
    apps="$HOME/Library/Application Support"
    themes="$apps/abnerworks.Typora/themes"
    code="$apps/Code/User"
    clangd="$HOME/Library/Preferences/clangd"
    ;;
  Linux)
    platform=Linux
    themes="$config/Typora/themes"
    code="$config/Code/User"
    clangd="$config/clangd"
    ;;
  *) echo '仅支持 macOS 和 Linux。' >&2; exit 1 ;;
esac

printf '%s\n' "系统：$platform" '1 kitty    2 Neovim    3 Zsh + Powerlevel10k    4 Typora 作业主题' \
  '5 VS Code  6 clangd    7 Git 全局 ignore' '输入编号，用空格或逗号分隔；a 全选，直接回车退出。'
IFS= read -r selection || exit 0
sources=()
targets=()
add() {
  sources+=("$1")
  targets+=("$2")
}
selection=${selection//,/ }
read -r -a choices <<< "$selection"
case "${choices[*]}" in '') exit 0 ;; a|all) choices=(1 2 3 4 5 6 7) ;; esac
seen=' '
for choice in "${choices[@]}"; do
  case "$seen" in *" $choice "*) continue ;; esac
  seen="$seen$choice "
  case "$choice" in
    1) add kitty "$config/kitty" ;;
    2) add nvim "$config/nvim" ;;
    3) add zsh/.zshrc "${ZDOTDIR:-$HOME}/.zshrc"; add zsh/.p10k.zsh "$HOME/.p10k.zsh" ;;
    4) for item in academic-homework.css academic.css academic; do
         add "typora/themes/$item" "$themes/$item"
       done ;;
    5) add vscode/settings.json "$code/settings.json" ;;
    6) add clangd/config.yaml "$clangd/config.yaml" ;;
    7) add git/ignore "$config/git/ignore" ;;
    *) printf '无效选项：%s\n' "$choice" >&2; exit 1 ;;
  esac
done

state="${XDG_STATE_HOME:-$HOME/.local/state}/dotfiles"
mkdir -p "$state"
state=$(cd "$state" && pwd -P)
lock="$state/install.lock"
mkdir "$lock" 2>/dev/null || { echo "无法取得安装锁：$lock" >&2; exit 1; }
trap 'rmdir "$lock"' EXIT
trap 'exit 130' INT
trap 'exit 143' TERM

backup=''
for i in "${!sources[@]}"; do
  name=${sources[i]}
  source="$repo/$name"
  target=${targets[i]}
  [[ -e "$source" && "$target" == /* ]] || { echo "配置来源缺失或目标路径无效：$name" >&2; exit 1; }
  mkdir -p "$(dirname "$target")"
  parent=$(cd "$(dirname "$target")" && pwd -P)
  target="$parent/${target##*/}"
  if [[ -e "$target" && "$target" -ef "$source" ]]; then
    printf '已安装：%s\n' "$target"
    continue
  fi
  if [[ -d "$target" && ! -L "$target" ]]; then
    case "$repo/" in "$target/"*) echo "目标包含仓库，请先将仓库移到其他目录：$target" >&2; exit 1 ;; esac
    case "$state/" in "$target/"*) echo "目标包含备份目录：$target" >&2; exit 1 ;; esac
  fi
  saved=''
  if [[ -e "$target" || -L "$target" ]]; then
    if [[ -z "$backup" ]]; then
      backup=$(mktemp -d "$state/backup-$(date +%Y%m%d-%H%M%S)-XXXXXX")
      printf '本次备份：%s\n' "$backup"
    fi
    saved="$backup/$name"
    mkdir -p "$(dirname "$saved")"
    mv "$target" "$saved"
    printf '%s\t%s\n' "$target" "$saved" >> "$backup/paths.tsv"
    printf '已备份：%s → %s\n' "$target" "$saved"
  fi
  if ! ln -s "$source" "$target"; then
    if [[ -n "$saved" && ! -e "$target" && ! -L "$target" ]]; then mv "$saved" "$target"; fi
    exit 1
  fi
  printf '已链接：%s\n' "$target"
done
