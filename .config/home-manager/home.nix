{ config, pkgs, inputs, ... }:

{
  home.username = "nil";
  home.homeDirectory = "/home/nil";
  home.stateVersion = "25.11";

  # 允许非自由软件
  nixpkgs.config.allowUnfree = true;

  # 启用 Hyprland
  wayland.windowManager.hyprland = {
    enable = true;
    package = inputs.hyprland.packages.${pkgs.system}.hyprland;
    xwayland.enable = true;
    
    settings = {
      monitor = ",preferred,auto,1";
      
      exec-once = [
        "fcitx5"
        "waybar"
        "mako"
      ];
      
      env = [
        "XCURSOR_SIZE,24"
        "QT_QPA_PLATFORM,wayland"
      ];
      
      input = {
        kb_layout = "cn";
        follow_mouse = 1;
        touchpad = {
          natural_scroll = true;
          disable_while_typing = true;
          tap-to-click = true;
        };
        sensitivity = 0;
      };

      # 触控板手势 - 三指滑动切换工作区
      gestures = {
        #workspace_swipe = true;
        #workspace_swipe_fingers = 3;
        workspace_swipe_distance = 300;
        workspace_swipe_invert = false;
        workspace_swipe_min_speed_to_force = 30;
        workspace_swipe_cancel_ratio = 0.5;
        workspace_swipe_create_new = false;
        workspace_swipe_forever = true;
      };
      
      general = {
        gaps_in = 5;
        gaps_out = 10;
        border_size = 2;
        "col.active_border" = "rgba(33ccffee) rgba(00ff99ee) 45deg";
        "col.inactive_border" = "rgba(595959aa)";
        layout = "dwindle";
        allow_tearing = false;
      };
      
      decoration = {
        rounding = 10;
        blur = {
          enabled = true;
          size = 3;
          passes = 1;
        };
        #drop_shadow = true;
        #shadow_range = 4;
        #shadow_render_power = 3;
        #"col.shadow" = "rgba(1a1a1aee)";
      };
      
      animations = {
        enabled = true;
        bezier = "myBezier, 0.05, 0.9, 0.1, 1.05";
        animation = [
          "windows, 1, 7, myBezier"
          "windowsOut, 1, 7, default, popin 80%"
          "border, 1, 10, default"
          "borderangle, 1, 8, default"
          "fade, 1, 7, default"
          "workspaces, 1, 6, default"
        ];
      };
      
      dwindle = {
        pseudotile = true;
        preserve_split = true;
      };

      
      "$mod" = "SUPER";
      
      bind = [
        "$mod, Return, exec, kitty"
        "$mod, Q, killactive,"
        "$mod, M, exit,"
        "$mod, E, exec, nautilus"
        "$mod, V, togglefloating,"
        "$mod, R, exec, rofi -show drun -show-icons"
        "$mod, P, pseudo,"
        "$mod, J, togglesplit,"

        "$mod, left, movefocus, l"
        "$mod, right, movefocus, r"
        "$mod, up, movefocus, u"
        "$mod, down, movefocus, d"

        "$mod, 1, workspace, 1"
        "$mod, 2, workspace, 2"
        "$mod, 3, workspace, 3"
        "$mod, 4, workspace, 4"
        "$mod, 5, workspace, 5"
        "$mod, 6, workspace, 6"
        "$mod, 7, workspace, 7"
        "$mod, 8, workspace, 8"
        "$mod, 9, workspace, 9"
        "$mod, 0, workspace, 10"

        "$mod SHIFT, 1, movetoworkspace, 1"
        "$mod SHIFT, 2, movetoworkspace, 2"
        "$mod SHIFT, 3, movetoworkspace, 3"
        "$mod SHIFT, 4, movetoworkspace, 4"
        "$mod SHIFT, 5, movetoworkspace, 5"
        "$mod SHIFT, 6, movetoworkspace, 6"
        "$mod SHIFT, 7, movetoworkspace, 7"
        "$mod SHIFT, 8, movetoworkspace, 8"
        "$mod SHIFT, 9, movetoworkspace, 9"
        "$mod SHIFT, 0, movetoworkspace, 10"

        "$mod, mouse:276, workspace, r+1"
        "$mod, mouse:275, workspace, r-1"

        ", Print, exec, grim -g \"$(slurp)\" - | wl-copy"
      ];

      # 音量控制 (bindel 支持按住重复)
      bindel = [
        ", XF86AudioRaiseVolume, exec, wpctl set-volume @DEFAULT_AUDIO_SINK@ 5%+"
        ", XF86AudioLowerVolume, exec, wpctl set-volume @DEFAULT_AUDIO_SINK@ 5%-"
        ", XF86MonBrightnessUp, exec, brightnessctl set 5%+"
        ", XF86MonBrightnessDown, exec, brightnessctl set 5%-"
      ];

      # 音量静音/媒体控制 (bindl 锁屏时也生效)
      bindl = [
        ", XF86AudioMute, exec, wpctl set-mute @DEFAULT_AUDIO_SINK@ toggle"
        ", XF86AudioMicMute, exec, wpctl set-mute @DEFAULT_AUDIO_SOURCE@ toggle"
        ", XF86AudioPlay, exec, playerctl play-pause"
        ", XF86AudioNext, exec, playerctl next"
        ", XF86AudioPrev, exec, playerctl previous"
      ];

      bindm = [
        "$mod, mouse:272, movewindow"
        "$mod, mouse:273, resizewindow"
      ];
    };
  };

  # Waybar 状态栏 - Tokyo Night 风格美化版
  programs.waybar = {
    enable = true;
    style = ''
      /* ===== 全局设置 ===== */
      * {
        border: none;
        border-radius: 0;
        font-family: "JetBrainsMono Nerd Font";
        font-size: 13px;
        min-height: 0;
      }

      /* ===== 主窗口 ===== */
      window#waybar {
        background: transparent;
        color: #cdd6f4;
      }

      window#waybar > box {
        margin: 8px 12px 0 12px;
        background: rgba(30, 30, 46, 0.85);
        border-radius: 12px;
        box-shadow: 0 2px 8px rgba(0, 0, 0, 0.3);
      }

      /* ===== 工作区 ===== */
      #workspaces {
        margin: 4px 8px;
        background: rgba(49, 50, 68, 0.6);
        border-radius: 8px;
        padding: 0 4px;
      }

      #workspaces button {
        padding: 4px 10px;
        margin: 4px 2px;
        color: #6c7086;
        border-radius: 6px;
        transition: all 0.2s ease;
      }

      #workspaces button:hover {
        background: rgba(137, 180, 250, 0.2);
        color: #89b4fa;
      }

      #workspaces button.active {
        background: linear-gradient(135deg, rgba(51, 204, 255, 0.4), rgba(0, 255, 153, 0.4));
        color: #cdd6f4;
        font-weight: bold;
      }

      #workspaces button.urgent {
        background: rgba(243, 139, 168, 0.4);
        color: #f38ba8;
      }

      /* ===== 当前窗口标题 ===== */
      #window {
        margin: 4px 8px;
        padding: 4px 12px;
        color: #a6adc8;
        font-style: italic;
      }

      /* ===== 时钟 ===== */
      #clock {
        margin: 4px 8px;
        padding: 4px 16px;
        background: rgba(49, 50, 68, 0.6);
        border-radius: 8px;
        color: #cdd6f4;
        font-weight: bold;
      }

      #clock:hover {
        background: rgba(137, 180, 250, 0.2);
      }

      /* ===== 通用模块样式 ===== */
      #pulseaudio,
      #backlight,
      #bluetooth,
      #network,
      #cpu,
      #memory,
      #battery,
      #tray {
        margin: 4px 2px;
        padding: 4px 12px;
        border-radius: 8px;
        transition: all 0.2s ease;
      }

      /* ===== 音量控制 ===== */
      #pulseaudio {
        background: rgba(137, 180, 250, 0.15);
        color: #89b4fa;
      }

      #pulseaudio:hover {
        background: rgba(137, 180, 250, 0.3);
      }

      #pulseaudio.muted {
        background: rgba(108, 112, 134, 0.3);
        color: #6c7086;
      }

      /* ===== 亮度 ===== */
      #backlight {
        background: rgba(249, 226, 175, 0.15);
        color: #f9e2af;
      }

      #backlight:hover {
        background: rgba(249, 226, 175, 0.3);
      }

      /* ===== 蓝牙 ===== */
      #bluetooth {
        background: rgba(137, 180, 250, 0.15);
        color: #89b4fa;
      }

      #bluetooth:hover {
        background: rgba(137, 180, 250, 0.3);
      }

      #bluetooth.disabled,
      #bluetooth.off {
        background: rgba(108, 112, 134, 0.2);
        color: #6c7086;
      }

      #bluetooth.connected {
        background: rgba(166, 227, 161, 0.15);
        color: #a6e3a1;
      }

      /* ===== 网络 ===== */
      #network {
        background: rgba(148, 226, 213, 0.15);
        color: #94e2d5;
      }

      #network:hover {
        background: rgba(148, 226, 213, 0.3);
      }

      #network.disconnected {
        background: rgba(243, 139, 168, 0.15);
        color: #f38ba8;
      }

      /* ===== CPU ===== */
      #cpu {
        background: rgba(180, 190, 254, 0.15);
        color: #b4befe;
      }

      #cpu:hover {
        background: rgba(180, 190, 254, 0.3);
      }

      /* ===== 内存 ===== */
      #memory {
        background: rgba(203, 166, 247, 0.15);
        color: #cba6f7;
      }

      #memory:hover {
        background: rgba(203, 166, 247, 0.3);
      }

      /* ===== 电池 ===== */
      #battery {
        background: rgba(166, 227, 161, 0.15);
        color: #a6e3a1;
      }

      #battery:hover {
        background: rgba(166, 227, 161, 0.3);
      }

      #battery.warning:not(.charging) {
        background: rgba(249, 226, 175, 0.2);
        color: #f9e2af;
      }

      #battery.critical:not(.charging) {
        background: rgba(243, 139, 168, 0.2);
        color: #f38ba8;
        animation: blink 1s infinite;
      }

      @keyframes blink {
        to {
          background: rgba(243, 139, 168, 0.4);
        }
      }

      /* ===== 托盘 ===== */
      #tray {
        margin-right: 8px;
        background: rgba(49, 50, 68, 0.6);
      }

      #tray > .passive {
        -gtk-icon-effect: dim;
      }

      #tray > .needs-attention {
        -gtk-icon-effect: highlight;
        background: rgba(243, 139, 168, 0.2);
      }

      /* ===== Tooltip 样式 ===== */
      tooltip {
        background: rgba(30, 30, 46, 0.95);
        border: 1px solid rgba(137, 180, 250, 0.3);
        border-radius: 8px;
      }

      tooltip label {
        color: #cdd6f4;
        padding: 4px;
      }
    '';
    settings = {
      mainBar = {
        layer = "top";
        position = "top";
        height = 40;
        margin-top = 6;
        margin-left = 10;
        margin-right = 10;
        spacing = 0;
        modules-left = [ "hyprland/workspaces" "hyprland/window" ];
        modules-center = [ "clock" ];
        modules-right = [ "tray" "pulseaudio" "backlight" "bluetooth" "network" "cpu" "memory" "battery" ];

        "hyprland/workspaces" = {
          format = "{icon}";
          format-icons = {
            "1" = "󰎤";
            "2" = "󰎧";
            "3" = "󰎪";
            "4" = "󰎭";
            "5" = "󰎱";
            "6" = "󰎳";
            "7" = "󰎶";
            "8" = "󰎹";
            "9" = "󰎼";
            "10" = "󰽽";
            active = "󰮯";
            urgent = "󰀨";
            default = "󰊠";
          };
          on-click = "activate";
          persistent-workspaces = {
            "*" = 5;
          };
        };

        "hyprland/window" = {
          format = "  {}";
          max-length = 35;
          separate-outputs = true;
          rewrite = {
            "(.*) — Mozilla Firefox" = "󰈹 $1";
            "(.*)Mozilla Firefox" = "󰈹 Firefox";
            "(.*) - kitty" = " $1";
            "kitty" = " Terminal";
            "(.*) - Visual Studio Code" = "󰨞 $1";
            "(.*)nvim(.*)" = " $1$2";
          };
        };

        clock = {
          format = "󰥔  {:%H:%M}";
          format-alt = "󰃭  {:%Y-%m-%d %A}";
          tooltip-format = "<big>{:%Y %B}</big>\n<tt><small>{calendar}</small></tt>";
        };

        cpu = {
          format = "󰻠  {usage}%";
          interval = 2;
          on-click = "kitty -e btop";
          tooltip-format = "CPU 使用率: {usage}%\n频率: {avg_frequency} GHz";
        };

        memory = {
          format = "󰍛  {}%";
          interval = 2;
          on-click = "kitty -e btop";
          tooltip-format = "内存: {used:0.1f}G / {total:0.1f}G\n交换: {swapUsed:0.1f}G / {swapTotal:0.1f}G";
        };

        battery = {
          states = {
            good = 95;
            warning = 30;
            critical = 15;
          };
          format = "{icon}  {capacity}%";
          format-charging = "󰂄  {capacity}%";
          format-plugged = "󰚥  {capacity}%";
          format-full = "󰁹  {capacity}%";
          format-icons = [ "󰂎" "󰁺" "󰁻" "󰁼" "󰁽" "󰁾" "󰁿" "󰂀" "󰂁" "󰂂" "󰁹" ];
          tooltip-format = "{timeTo}\n功率: {power:.1f}W\n容量: {capacity}%";
        };

        network = {
          format-wifi = "󰤨  {essid}";
          format-ethernet = "󰈀  {ipaddr}";
          format-linked = "󰈀  {ifname}";
          format-disconnected = "󰤭  断开";
          format-alt = "󰩟  {bandwidthDownBits}  󰩠  {bandwidthUpBits}";
          tooltip-format-wifi = "WiFi: {essid} ({signalStrength}%)\n频段: {frequency} GHz\nIP: {ipaddr}\n网关: {gwaddr}";
          tooltip-format-ethernet = "接口: {ifname}\nIP: {ipaddr}\n网关: {gwaddr}";
          on-click = "nm-connection-editor";
          on-click-right = "kitty -e nmtui";
        };

        pulseaudio = {
          format = "{icon}  {volume}%";
          format-bluetooth = "󰂯  {volume}%";
          format-bluetooth-muted = "󰂲  静音";
          format-muted = "󰖁  静音";
          format-icons = {
            headphone = "󰋋";
            headset = "󰋎";
            phone = "󰏲";
            portable = "󰏲";
            car = "󰄋";
            default = [ "󰕿" "󰖀" "󰕾" ];
          };
          on-click = "wpctl set-mute @DEFAULT_AUDIO_SINK@ toggle";
          on-click-right = "pavucontrol";
          on-scroll-up = "wpctl set-volume @DEFAULT_AUDIO_SINK@ 5%+";
          on-scroll-down = "wpctl set-volume @DEFAULT_AUDIO_SINK@ 5%-";
          tooltip-format = "音量: {volume}%\n设备: {desc}";
        };

        backlight = {
          format = "{icon}  {percent}%";
          format-icons = [ "󰃞" "󰃟" "󰃠" ];
          on-scroll-up = "brightnessctl set 5%+";
          on-scroll-down = "brightnessctl set 5%-";
          on-click = "brightnessctl set 100%";
          on-click-right = "brightnessctl set 30%";
          tooltip-format = "亮度: {percent}%";
        };

        bluetooth = {
          format = "󰂯";
          format-connected = "󰂱  {device_alias}";
          format-connected-battery = "󰂱  {device_alias} 󰥈 {device_battery_percentage}%";
          format-disabled = "󰂲";
          format-off = "󰂲";
          tooltip-format = "{controller_alias}\t{controller_address}";
          tooltip-format-connected = "{controller_alias}\t{controller_address}\n\n{device_enumerate}";
          tooltip-format-enumerate-connected = "{device_alias}\t{device_address}";
          tooltip-format-enumerate-connected-battery = "{device_alias}\t{device_address}\t{device_battery_percentage}%";
          on-click = "blueman-manager";
          on-click-right = "bluetoothctl power toggle";
        };

        tray = {
          icon-size = 18;
          spacing = 10;
        };
      };
    };
  };

  # 基础应用
  home.packages = with pkgs; [
    kitty
    nautilus
    grim
    slurp
    wl-clipboard
    mako
    brightnessctl
    pamixer
    playerctl
    networkmanagerapplet
    blueman
    fastfetch
    ripgrep
    fd
    # Waybar 交互工具
    btop                # 系统监控
    pavucontrol         # 音量控制 GUI
    networkmanager      # 网络管理
  ];

  # Rofi 应用启动器 (替代 wofi)
  programs.rofi = {
    enable = true;
    package = pkgs.rofi;
    terminal = "kitty";
    theme = let
      inherit (config.lib.formats.rasi) mkLiteral;
    in {
      "*" = {
        bg = mkLiteral "#1e1e2e";
        bg-alt = mkLiteral "#313244";
        fg = mkLiteral "#cdd6f4";
        fg-alt = mkLiteral "#6c7086";
        accent = mkLiteral "#89b4fa";
        urgent = mkLiteral "#f38ba8";

        background-color = mkLiteral "transparent";
        text-color = mkLiteral "@fg";
        margin = 0;
        padding = 0;
        spacing = 0;
      };

      "window" = {
        location = mkLiteral "center";
        width = 600;
        background-color = mkLiteral "@bg";
        border = mkLiteral "2px solid";
        border-color = mkLiteral "@accent";
        border-radius = mkLiteral "12px";
      };

      "mainbox" = {
        padding = mkLiteral "12px";
      };

      "inputbar" = {
        background-color = mkLiteral "@bg-alt";
        border-radius = mkLiteral "8px";
        padding = mkLiteral "12px";
        spacing = mkLiteral "8px";
        children = map mkLiteral [ "prompt" "entry" ];
      };

      "prompt" = {
        text-color = mkLiteral "@accent";
      };

      "entry" = {
        placeholder = "Search...";
        placeholder-color = mkLiteral "@fg-alt";
      };

      "listview" = {
        margin = mkLiteral "12px 0 0 0";
        lines = 8;
        columns = 1;
        fixed-height = mkLiteral "false";
      };

      "element" = {
        padding = mkLiteral "10px";
        spacing = mkLiteral "10px";
        border-radius = mkLiteral "8px";
      };

      "element selected" = {
        background-color = mkLiteral "@bg-alt";
      };

      "element-icon" = {
        size = mkLiteral "24px";
        vertical-align = mkLiteral "0.5";
      };

      "element-text" = {
        vertical-align = mkLiteral "0.5";
      };

      "element urgent" = {
        text-color = mkLiteral "@urgent";
      };

      "element selected urgent" = {
        background-color = mkLiteral "@urgent";
        text-color = mkLiteral "@bg";
      };
    };
    extraConfig = {
      modi = "drun,run,window";
      show-icons = true;
      icon-theme = "Papirus-Dark";
      drun-display-format = "{name}";
      disable-history = false;
      sidebar-mode = false;
    };
  };

  # Neovim 配置
  programs.neovim = {
    enable = true;
    defaultEditor = true;
    viAlias = true;
    vimAlias = true;

    plugins = with pkgs.vimPlugins; [
      # 主题
      tokyonight-nvim

      # 文件树
      nvim-tree-lua
      nvim-web-devicons

      # 状态栏
      lualine-nvim

      # 语法高亮
      nvim-treesitter.withAllGrammars

      # 模糊搜索
      telescope-nvim
      plenary-nvim

      # 自动补全
      nvim-cmp
      cmp-nvim-lsp
      cmp-buffer
      cmp-path
      luasnip
      cmp_luasnip

      # LSP
      nvim-lspconfig

      # 自动括号
      nvim-autopairs

      # Git 集成
      gitsigns-nvim

      # 缩进线
      indent-blankline-nvim

      # 注释
      comment-nvim

      # 快速跳转
      hop-nvim
    ];

    extraLuaConfig = ''
      -- 基础设置
      vim.opt.number = true
      vim.opt.relativenumber = true
      vim.opt.tabstop = 2
      vim.opt.shiftwidth = 2
      vim.opt.expandtab = true
      vim.opt.smartindent = true
      vim.opt.termguicolors = true
      vim.opt.signcolumn = "yes"
      vim.opt.clipboard = "unnamedplus"
      vim.opt.mouse = "a"
      vim.opt.ignorecase = true
      vim.opt.smartcase = true
      vim.opt.updatetime = 250
      vim.opt.cursorline = true

      -- 主题
      require("tokyonight").setup({
        style = "night",
        transparent = true,
      })
      vim.cmd[[colorscheme tokyonight]]

      -- Leader 键
      vim.g.mapleader = " "

      -- 文件树
      require("nvim-tree").setup()
      vim.keymap.set("n", "<leader>e", ":NvimTreeToggle<CR>")

      -- 状态栏
      require("lualine").setup({
        options = { theme = "tokyonight" }
      })

      -- Treesitter
      require("nvim-treesitter.configs").setup({
        highlight = { enable = true },
        indent = { enable = true },
      })

      -- Telescope
      local telescope = require("telescope.builtin")
      vim.keymap.set("n", "<leader>ff", telescope.find_files)
      vim.keymap.set("n", "<leader>fg", telescope.live_grep)
      vim.keymap.set("n", "<leader>fb", telescope.buffers)

      -- 自动补全
      local cmp = require("cmp")
      local luasnip = require("luasnip")
      cmp.setup({
        snippet = {
          expand = function(args)
            luasnip.lsp_expand(args.body)
          end,
        },
        mapping = cmp.mapping.preset.insert({
          ["<C-b>"] = cmp.mapping.scroll_docs(-4),
          ["<C-f>"] = cmp.mapping.scroll_docs(4),
          ["<C-Space>"] = cmp.mapping.complete(),
          ["<C-e>"] = cmp.mapping.abort(),
          ["<CR>"] = cmp.mapping.confirm({ select = true }),
          ["<Tab>"] = cmp.mapping.select_next_item(),
          ["<S-Tab>"] = cmp.mapping.select_prev_item(),
        }),
        sources = cmp.config.sources({
          { name = "nvim_lsp" },
          { name = "luasnip" },
          { name = "buffer" },
          { name = "path" },
        }),
      })

      -- 自动括号
      require("nvim-autopairs").setup()

      -- Git 标记
      require("gitsigns").setup()

      -- 缩进线
      require("ibl").setup()

      -- 注释
      require("Comment").setup()

      -- Hop 快速跳转
      require("hop").setup()
      vim.keymap.set("n", "<leader>hw", ":HopWord<CR>")
      vim.keymap.set("n", "<leader>hl", ":HopLine<CR>")

      -- 常用快捷键
      vim.keymap.set("n", "<leader>w", ":w<CR>")
      vim.keymap.set("n", "<leader>q", ":q<CR>")
      vim.keymap.set("n", "<C-h>", "<C-w>h")
      vim.keymap.set("n", "<C-j>", "<C-w>j")
      vim.keymap.set("n", "<C-k>", "<C-w>k")
      vim.keymap.set("n", "<C-l>", "<C-w>l")
    '';
  };

  # Zsh 配置
  programs.zsh = {
    enable = true;
    autosuggestion.enable = true;
    syntaxHighlighting.enable = true;

    oh-my-zsh = {
      enable = true;
      theme = "agnoster";
      plugins = [
        "git"
        "sudo"
        "docker"
        "history"
      ];
    };

    initExtra = ''
      # 显示 fastfetch
      fastfetch
    '';
  };

  # fzf 配置
  programs.fzf = {
    enable = true;
    enableZshIntegration = true;
    defaultOptions = [
      "--height 40%"
      "--layout=reverse"
      "--border"
    ];
  };

  # GTK 主题
  gtk = {
    enable = true;
    theme = {
      name = "Catppuccin-Mocha-Standard-Blue-Dark";
      package = pkgs.catppuccin-gtk.override {
        accents = [ "blue" ];
        variant = "mocha";
      };
    };
    iconTheme = {
      name = "Papirus-Dark";
      package = pkgs.papirus-icon-theme;
    };
    cursorTheme = {
      name = "Bibata-Modern-Classic";
      package = pkgs.bibata-cursors;
      size = 24;
    };
    font = {
      name = "Noto Sans CJK SC";
      size = 11;
    };
  };

  # Kitty 终端配置
  programs.kitty = {
    enable = true;
    themeFile = "tokyo_night_night";
    font = {
      name = "JetBrainsMono Nerd Font";
      size = 12;
    };
    settings = {
      background_opacity = "0.9";
      confirm_os_window_close = 0;
    };
  };

  programs.home-manager.enable = true;
}
