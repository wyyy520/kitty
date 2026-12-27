# Kitty + Zsh 开箱配置

这套配置把 Kitty 终端、Zsh 命令行、Starship 提示符和 Tokyo Night 配色放在一起。按下面步骤安装依赖并复制配置后，打开 Kitty 就会进入配置好的 Zsh。

## 需要安装什么

- **Kitty**：终端程序。需要能显示图形窗口的 Linux 桌面，或支持图形应用的 WSLg。
- **Zsh**：Kitty 启动的命令行 Shell。
- **Starship**：提示符美化工具。没有它时仍能使用 Zsh，提示符会退回到简单样式。
- **JetBrainsMono Nerd Font**：配置指定的字体。Nerd Font 版本包含提示符图标所需的符号。

### Fedora

```sh
sudo dnf install kitty zsh starship
```

### macOS（Homebrew）

```sh
brew install --cask kitty
brew install zsh starship
```

字体 ZIP 下载地址：https://github.com/ryanoasis/nerd-fonts/releases/latest/download/JetBrainsMono.zip

下载并解压 ZIP，安装其中的字体文件，然后重启 Kitty。确认系统字体名称为 `JetBrainsMono Nerd Font`。也可以运行 `kitty +list-fonts` 查看 Kitty 能识别的字体名称。如果名称不同，请修改 `jetbrains-font.conf` 中的 `font_family`，让它与系统显示的名称一致。

Windows 用户可以在启用了 WSLg 的 WSL Linux 环境中运行 Kitty。需要在该 Linux 环境里安装 Kitty、Zsh、Starship 和字体，并将本配置放进该环境的 Kitty 配置目录。普通 Windows 命令提示符或 PowerShell 不是这里所说的 Kitty 图形运行环境。

## 安装配置

Kitty 默认从 `~/.config/kitty` 读取配置。把本目录里的文件和文件夹整体复制到这个位置，保留目录结构。例如已经在 Linux 或 macOS 终端中进入本项目目录时，可以运行：

```sh
mkdir -p ~/.config/kitty
cp -a basic.conf kitty.conf jetbrains-font.conf tokyo-night.conf vi-mode.conf starship.toml zshrc .zshenv .zprofile .zshrc kitty.app.png plugins ~/.config/kitty/
```

如果 `~/.config/kitty` 里已经有你自己的配置，先备份或手动合并，避免覆盖原文件。配置使用相对路径加载 `*.conf`，并从配置目录根部读取 `.zshenv`、`.zprofile`、`.zshrc` 和 `zshrc`，再从 `plugins/` 读取建议插件，因此不要只复制 `kitty.conf`。

完成后启动或重新打开 Kitty。Kitty 会启动 Zsh，Zsh 会读取原有的用户配置，再加载本目录附带的 Zsh 设置。原有的 `.zshrc`、`.zprofile` 和 `.zshenv` 会在存在时继续加载。

## 常用按键

| 按键 | 功能 |
| --- | --- |
| `Ctrl+Shift+Enter` | 在当前目录创建分屏 |
| `Ctrl+Shift+T` | 在当前目录创建标签页 |
| `Ctrl+Shift+H/J/K/L` | 移动到左、下、上、右侧分屏 |
| `Ctrl+Shift+Space` | 切换窗口布局 |
| `Ctrl+Shift+Z` | 切换到 stack 布局 |
| `Ctrl+Shift+[` / `]` | 上一个 / 下一个标签页 |
| `Ctrl+Shift+C` / `V` | 复制 / 粘贴 |
| `Ctrl+Shift+F` | 打开滚动内容查看器 |
| `Ctrl+Shift+F5` | 重新加载 Kitty 配置 |
| `Ctrl+R` | 搜索 Zsh 命令历史 |

Zsh 命令行启用了 vi 编辑模式。按 `Esc` 进入命令模式，按 `i` 回到插入模式。输入过的命令会保存到 Zsh 历史记录中。

## 配置文件各自负责什么

- `kitty.conf` 是入口，加载 Kitty 的基础设置、字体、主题和快捷键，并设置启动 Zsh 的命令。
- `basic.conf` 保存窗口间距、透明度、布局等外观与行为设置。
- `jetbrains-font.conf` 设置字体和字号。
- `tokyo-night.conf` 设置 Kitty 的 Tokyo Night 配色。
- `vi-mode.conf` 设置 Kitty 窗口、标签页和剪贴板快捷键。
- `.zshenv`、`.zprofile` 和 `.zshrc` 位于配置目录根部。它们让 Kitty 加载此目录的 Zsh 配置，同时保留已有的用户配置。
- `zshrc` 设置历史记录、vi 编辑模式、Starship 和自动建议。
- `plugins/zsh-autosuggestions/` 是随配置附带的命令建议插件，不需要另外下载。
- `starship.toml` 是 Starship 提示符配置。

## 遇到问题时

- **打开 Kitty 后找不到 `zsh`**：确认 Zsh 已安装，并在终端运行 `zsh --version`。
- **字体显示成方框或提示找不到字体**：确认安装的是 JetBrainsMono Nerd Font，再用 `kitty +list-fonts` 检查名称，并核对 `jetbrains-font.conf` 的 `font_family`。
- **没有 Starship 提示符**：确认 Starship 已安装，并运行 `starship --version`。Zsh 仍会启动，只是使用简单提示符。
- **快捷键或配色没有变化**：确认配置文件都在 `~/.config/kitty`，然后重启 Kitty，或按 `Ctrl+Shift+F5` 重新加载配置。
- **想恢复自己的 Zsh 配置**：Kitty 专用的 `ZDOTDIR` 设置只应用于由此 Kitty 配置启动的 Zsh。检查配置目录根部的 `.zshenv`、`.zprofile` 和 `.zshrc` 是否能找到并加载原有用户启动文件。
