# dotfiles

我的 kitty、Zsh 和 Neovim 配置，供 Linux 和 macOS 共用。

| 仓库内文件 | 安装位置 | 内容 |
| --- | --- | --- |
| `kitty/` | `${XDG_CONFIG_HOME:-~/.config}/kitty/` | Catppuccin Mocha、14 磅 JetBrainsMono Nerd Font、半透明背景、光标拖尾 |
| `nvim/` | `${XDG_CONFIG_HOME:-~/.config}/nvim/` | LazyVim、插件锁文件、透明 Tokyo Night 配色、系统剪贴板和 CMake 插件配置 |
| `zsh/.zshrc` | `${ZDOTDIR:-~}/.zshrc` | Oh My Zsh、git 插件、常用别名和可选工具初始化 |
| `zsh/.p10k.zsh` | `~/.p10k.zsh` | Powerlevel10k 提示符样式 |

## 安装

先安装 Git、kitty、JetBrainsMono Nerd Font、Zsh 和符合 LazyVim 要求的 Neovim。kitty 的光标动效需要支持自定义着色器的版本。Zsh 的完整外观需要 Oh My Zsh 和 Powerlevel10k，后者放在 Oh My Zsh 自定义主题目录的 `powerlevel10k/`。Neovim 首次启动会联网安装插件。CMake 工作流需要本机有 CMake；Linux 上使用系统剪贴板还需要对应显示协议的剪贴板工具。

克隆后进入仓库目录。在新设备上可以按需执行以下命令。它们创建软链接，已有文件或目录会跳过。要采用仓库版本，先将对应旧配置移走备份，再执行一次。

```sh
config_dir="${XDG_CONFIG_HOME:-$HOME/.config}"
zsh_dir="${ZDOTDIR:-$HOME}"
mkdir -p "$config_dir" "$zsh_dir"
link_config() {
  if [ -e "$2" ] || [ -L "$2" ]; then
    printf '已跳过已有配置 %s\n' "$2"
  else
    ln -s "$PWD/$1" "$2"
  fi
}
link_config kitty "$config_dir/kitty"
link_config nvim "$config_dir/nvim"
link_config zsh/.zshrc "$zsh_dir/.zshrc"
link_config zsh/.p10k.zsh "$HOME/.p10k.zsh"
```

机器专属的 Conda 初始化、代理和私有环境变量放在 `${ZDOTDIR:-$HOME}/.zshrc.local`。安装了 lsd 时启用对应别名；只有 fdfind 的设备会自动使用 fd 别名。
