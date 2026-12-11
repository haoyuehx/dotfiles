# dotfiles

我的终端、编辑器和课程作业排版配置，供 Linux 和 macOS 共用。

| 仓库内文件 | 安装位置 | 内容 |
| --- | --- | --- |
| `kitty/` | `${XDG_CONFIG_HOME:-~/.config}/kitty/` | Catppuccin Mocha、14 磅 JetBrainsMono Nerd Font、半透明背景、光标拖尾 |
| `nvim/` | `${XDG_CONFIG_HOME:-~/.config}/nvim/` | LazyVim、插件锁文件、透明 Tokyo Night 配色、系统剪贴板和 CMake 插件配置 |
| `zsh/.zshrc` | `${ZDOTDIR:-~}/.zshrc` | Oh My Zsh、git 插件、常用别名和可选工具初始化 |
| `zsh/.p10k.zsh` | `~/.p10k.zsh` | Powerlevel10k 提示符样式 |

## 安装

先安装 Git、kitty、JetBrainsMono Nerd Font、Zsh 和符合 LazyVim 要求的 Neovim。kitty 的光标动效需要支持自定义着色器的版本。Zsh 的完整外观需要 Oh My Zsh 和 Powerlevel10k，后者放在 Oh My Zsh 自定义主题目录的 `powerlevel10k/`。Neovim 首次启动会联网安装插件。CMake 工作流需要本机有 CMake；Linux 上使用系统剪贴板还需要对应显示协议的剪贴板工具。

在新电脑上使用有权访问此私有仓库的 GitHub 账号克隆，然后运行交互式安装脚本。

```sh
git clone https://github.com/haoyuehx/dotfiles.git
cd dotfiles
./install.sh
```

脚本自动识别 macOS 或 Linux。输入例如 `3,4,5` 可安装 Zsh、Typora 和 VS Code，输入 `a` 全选，直接回车退出。脚本链接配置文件，应用程序、字体和编辑器插件需另行安装。软链接依赖此仓库的位置，请保留克隆目录。

已有的目标文件、目录或软链接会先移入 `${XDG_STATE_HOME:-$HOME/.local/state}/dotfiles/backup-日期时间-随机后缀/`。每次备份单独存放，`paths.tsv` 两列分别是原路径和备份路径。要还原某项，先移除脚本创建的对应软链接，再将备份移回第一列的路径。重复安装会跳过已经指向当前仓库配置的项目。kitty 和 Neovim 按整个目录安装，Typora 只替换本仓库提供的三个主题项目。

机器专属的 Conda 初始化、代理和私有环境变量放在 `${ZDOTDIR:-$HOME}/.zshrc.local`。安装了 lsd 时启用对应别名；只有 fdfind 的设备会自动使用 fd 别名。

## 在 macOS 上使用 Typora、VS Code、clangd 和 Git 配置

在安装菜单中选择 `4,5,6,7`。脚本使用以下 macOS 目标位置：

| 配置 | 安装位置 |
|---|---|
| Typora | `~/Library/Application Support/abnerworks.Typora/themes/` |
| VS Code | `~/Library/Application Support/Code/User/settings.json` |
| clangd | `~/Library/Preferences/clangd/config.yaml` |
| Git ignore | `${XDG_CONFIG_HOME:-$HOME/.config}/git/ignore` |

已有 VS Code 设置会整体备份；如需保留个别设置，可从备份中合并。

- **Typora**：重启后从「主题」菜单选择 **Academic Homework**。如果主题未出现，在「设置 → 外观 → 打开主题文件夹」中确认实际目录。仓库附带 STIX Two、Latin Modern Mono 字体及许可证，导出用的字体样式也从本地加载。要匹配中文作业的字形，可在 macOS「字体册」安装霞鹜文楷屏幕阅读版（LXGW WenKai Screen）。[Typora 主题说明](https://support.typora.io/About-Themes/)
- **VS Code**：这里使用稳定版默认配置文件。安装 One Dark Pro、Material Icon Theme 可还原配色和图标；安装 VSCodeVim 可启用空格 Leader 和 `jj` 退出插入模式。编辑器字体首选 JetBrainsMono Nerd Font。语言格式化器按实际需要安装，例如 JSONC 使用 Prettier，C++ 使用 clangd。Remote SSH 主机、工具绝对路径和机器专属参数由各设备单独配置。[VS Code 用户设置](https://code.visualstudio.com/docs/configure/settings)
- **clangd**：打开 C/C++ 项目，重启语言服务器即可应用。配置会在悬停时显示类型别名信息，并启用严格的未使用头文件诊断。[clangd 配置说明](https://clangd.llvm.org/config)
- **Git**：全局规则会忽略各仓库中的 `.claude/settings.local.json`。可在任一 Git 仓库运行 `git check-ignore -v --no-index .claude/settings.local.json` 查看命中的文件和行号。如果 `git config --get core.excludesFile` 已指定其他文件，请把规则合并到那个文件。已经跟踪的文件会继续被跟踪。
