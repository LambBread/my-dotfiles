{
    theme,
    pkgs,
    ...
}:
{
    programs.fastfetch.enable = true;
    home.packages = with pkgs; [
        hyfetch
    ];
    xdg.configFile."fastfetch/presets/default.jsonc".text = ''
        {
          "$schema": "https://github.com/fastfetch-cli/fastfetch/raw/dev/doc/json_schema.json",
          "modules": [
            "title",
            "separator",
            "os",
            "host",
            "kernel",
            "uptime",
            "packages",
            "shell",
            "display",
            "de",
            "wm",
            "wmtheme",
            "theme",
            "icons",
            "font",
            "cursor",
            "terminal",
            "terminalfont",
            "cpu",
            "gpu",
            "memory",
            "swap",
            "disk",
            "localip",
            "battery",
            "poweradapter",
            "locale",
            "break",
            "colors"
          ]
        }
    '';

    xdg.configFile."fastfetch/config.jsonc".text = ''
        {
          "$schema": "https://github.com/fastfetch-cli/fastfetch/raw/dev/doc/json_schema.json",
          "display": {
              "separator": " │ ",
              "color":
              {
                    "keys": "95",
                    "title": "95",
                    "separator": "95",
              },
              "disableLinewrap": true
          },
          "modules": [
              {
                  "type": "custom",
                  "key": " ",
                  "format": "{#1;95}╭────── System ──┬─────────────────────────────────────────────╮"
              },
            {
                "type": "os",
                "key": "{#95}│{#95}  OS          ",
                "format": "{pretty-name} {arch}\u001b[111G{#95}│"
            },
            {
                "type": "host",
                "key": "{#95}│{#95}  Host        ",
                "format": "{name}\u001b[111G{#95}│"
            },
            {
                "type": "kernel",
                "key": "{#95}│{#95}  Kernel      ",
                "format": "{sysname} {release}\u001b[111G{#95}│"
            },
            {
                "type": "packages",
                "key": "{#95}│{#95} 󰆧 Packages    ",
                "format": "{nix-all} (nix), {flatpak-all} (flatpak)\u001b[111G{#95}│",
                "combined": true
            },
            {
                "type": "shell",
                "key": "{#95}│{#95}  Shell       ",
                "format": "{pretty-name} {version}\u001b[111G{#95}│"
            },
            {
                "type": "uptime",
                "key": "{#95}│{#95} 󰥔 Uptime      ",
                "format": "{formatted}\u001b[111G{#95}│"
            },
            

              {
                  "type": "custom",
                  "key": " ",
                  "format": "{#1;95}├────── Hardware ┼─────────────────────────────────────────────┤"
              },
            
            {
                "type": "memory",
                "key": "{#95}│{#${theme.utils.ansiForeground theme.colors.l_pink}}  RAM         ",
                "percent":
                {
                    "type": ["num", "bar"]
                },
                "format": "{percentage-bar}\u001b[111G{#95}│",
                "keyColor": "${theme.utils.ansiForeground theme.colors.l_pink}"
            },
            {
                "type": "swap",
                "key": "{#95}│{#${theme.utils.ansiForeground theme.colors.l_pink}}  Swap        ",
                "percent":
                {
                    "type": ["num", "bar"]
                },
                "format": "{percentage-bar}\u001b[111G{#95}│",
                "keyColor": "${theme.utils.ansiForeground theme.colors.l_pink}"
            },
            {
                "type": "disk",
                "key": "{#95}│{#${theme.utils.ansiForeground theme.colors.l_pink}} 󰋊 Disk        ",
                "percent": {
                    "type": ["num", "bar"]
                },
                "format": "{size-percentage-bar} {mountpoint} ({filesystem})\u001b[111G{#95}│",
                "keyColor": "${theme.utils.ansiForeground theme.colors.l_pink}"
            },
            {
                "type": "battery",
                "key": "{#95}│{#${theme.utils.ansiForeground theme.colors.l_pink}}  Battery     ",
                "keyColor": "${theme.utils.ansiForeground theme.colors.l_pink}",
                "percent": {
                    "type": ["num", "bar"]
                },
                "format": "{capacity-bar}\u001b[111G{#95}│"
            },
            {
                "type": "cpu",
                "key": "{#95}│{#${theme.utils.ansiForeground theme.colors.l_pink}}  CPU         ",
                "keyColor": "${theme.utils.ansiForeground theme.colors.l_pink}",
                "format": "{name} @ {freq-max}\u001b[111G{#95}│"
            },
            {
                "type": "gpu",
                "key": "{#95}│{#${theme.utils.ansiForeground theme.colors.l_pink}}  GPU         ",
                "format": "{name}\u001b[111G{#95}│",
                "keyColor": "${theme.utils.ansiForeground theme.colors.l_pink}"
            },
            {
                "type": "display",
                "key": "{#95}│{#${theme.utils.ansiForeground theme.colors.l_pink}} 󰍹 Display     ",
                "format": "{name} {width}x{height} @ {refresh-rate}Hz\u001b[111G{#95}│",
                "keyColor": "${theme.utils.ansiForeground theme.colors.l_pink}"
            },

            
            {
                "type": "custom",
                "key": " ",
                "format": "{#1;95}├────── Theme ───┼─────────────────────────────────────────────┤"
            },
            {
                "type": "wm",
                "key": "{#95}│{#94} 󱂬 WM          ",
                "keyColor": "94",
                "format": "{pretty-name} ({protocol-name})\u001b[111G{#95}│"
            },
            {
                "type": "theme",
                "key": "{#95}│{#94}  Theme       ",
                "keyColor": "94",
                "format": "{theme1}, {theme2}\u001b[111G{#95}│"
            },
            {
                "type": "icons",
                "key": "{#95}│{#94}  Icons       ",
                "keyColor": "94",
                "format": "{icons2:43} \u001b[111G{#95}│"
            },
            {
                "type": "font",
                "key": "{#95}│{#94}  Font        ",
                "keyColor": "94",
                "format": "{combined:43} \u001b[111G{#95}│"
            },
            {
                "type": "custom",
                "key": " ",
                "format": "{#1;95}╰────────────────┴─────────────────────────────────────────────╯"
            },

            "break",
            
            {
                "type": "custom",
                "key": " ",
                "format": "{#${theme.utils.ansiForeground theme.colors.black_alt}} {#30} {#${theme.utils.ansiForeground theme.colors.m_magenta}} {#35} {#95} {#${theme.utils.ansiForeground theme.colors.m_white}} {#90}"
            },
            {
                "type": "custom",
                "key": " ",
                "format": "{#31} {#32} {#33} {#34} {#36} {#37} {#${theme.utils.ansiForeground theme.colors.pink}}"
            },
            {
                "type": "custom",
                "key": " ",
                "format": "{#91} {#92} {#93} {#94} {#96} {#97} {#${theme.utils.ansiForeground theme.colors.l_pink}}"
            }
          ]
        }
    '';

    xdg.configFile."hyfetch.json".text = ''
        {
            "preset": "transgender",
            "mode": "rgb",
            "auto_detect_light_dark": true,
            "light_dark": "dark",
            "lightness": 0.65,
            "color_align": {
                "mode": "horizontal"
            },
            "backend": "fastfetch",
            "args": null,
            "distro": null,
            "pride_month_disable": false,
            "custom_ascii_path": null,
            "custom_presets": null,
            "palette_glyph": null,
            "palette_type": null
        }

    '';

    # xdg.configFile."fastfetch/logos".source = ./fastfetch/logos;
}
