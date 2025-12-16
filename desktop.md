# NixOS Hyprland 桌面环境

## 登录管理器

使用 **greetd + tuigreet** 作为登录管理器（轻量级 TUI 界面）
- 支持记住上次登录的用户和会话
- 密码显示为星号
- 自动启动 Hyprland

## 快捷键

### 基本操作
| 快捷键 | 功能 |
|--------|------|
| `Super + Return` | 打开 Kitty 终端 |
| `Super + R` | 打开 Rofi 应用启动器 |
| `Super + Q` | 关闭当前窗口 |
| `Super + E` | 打开文件管理器 |
| `Super + V` | 切换浮动模式 |
| `Super + M` | 退出 Hyprland |
| `Print` | 截图（选区） |

### 工作区
| 快捷键 | 功能 |
|--------|------|
| `Super + 1-0` | 切换工作区 1-10 |
| `Super + Shift + 1-0` | 移动窗口到工作区 |
| **三指左右滑动** | 切换相邻工作区 |

### 窗口管理
| 快捷键 | 功能 |
|--------|------|
| `Super + 方向键` | 切换焦点 |
| `Super + 鼠标左键拖动` | 移动窗口 |
| `Super + 鼠标右键拖动` | 调整窗口大小 |

### 媒体控制
| 快捷键 | 功能 |
|--------|------|
| `音量+/-键` | 调整音量 |
| `静音键` | 切换静音 |
| `亮度+/-键` | 调整屏幕亮度 |

## Waybar 状态栏

Tokyo Night / Catppuccin 风格，使用 Nerd Font 图标：

| 模块 | 图标 | 左键点击 | 右键点击 | 滚轮 |
|------|------|----------|----------|------|
| 工作区 | 󰎤󰎧󰎪... | 切换工作区 | - | - |
| 时钟 | 󰥔 | 切换日期/时间格式 | - | - |
| 音量 | 󰕾/󰖁 | 静音切换 | pavucontrol | 调整音量 |
| 亮度 | 󰃠 | 设为100% | 设为30% | 调整亮度 |
| 网络 | 󰤨/󰤭 | 网络设置 | nmtui | - |
| 蓝牙 | 󰂯/󰂲 | 蓝牙管理器 | 开关蓝牙 | - |
| CPU | 󰻠 | btop | - | - |
| 内存 | 󰍛 | btop | - | - |
| 电池 | 󰁹/󰂄 | - | - | - |

## 已安装的组件

| 组件 | 说明 |
|------|------|
| **Hyprland** | Wayland 合成器/窗口管理器 |
| **greetd + tuigreet** | 登录管理器 |
| **Waybar** | 状态栏 (Nerd Font 图标) |
| **Rofi** | 应用启动器 (替代 wofi) |
| **Kitty** | 终端 (Tokyo Night 主题) |
| **Neovim** | 编辑器 (完整 IDE 配置) |
| **Mako** | 通知守护进程 |
| **Grim/Slurp** | 截图工具 |
| **fcitx5** | 中文输入法 |
| **btop** | 系统监控 |
| **pavucontrol** | 音量控制 |

## 主题

- **GTK 主题**: Catppuccin Mocha Blue
- **图标主题**: Papirus Dark
- **光标主题**: Bibata Modern Classic
- **终端主题**: Tokyo Night

## 配置文件位置

| 配置 | 路径 |
|------|------|
| NixOS 系统配置 | `/etc/nixos/configuration.nix` |
| Home Manager 配置 | `~/.config/home-manager/home.nix` |
| Flake 配置 | `/etc/nixos/flake.nix` |

## 应用配置更改

```bash
# 系统配置
sudo nixos-rebuild switch --flake /etc/nixos#nixos

# Home Manager 配置
home-manager switch --flake ~/.config/home-manager
```

## 触控板手势

| 手势 | 功能 |
|------|------|
| 三指左滑 | 下一个工作区 |
| 三指右滑 | 上一个工作区 |
| 双指滚动 | 自然滚动 |
| 点击触控板 | 左键点击 |
