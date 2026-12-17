{
    pkgs,
    theme,
    personal,
    ...
}:
let
    desktop = {
        minimum_height = "${toString (1080 - (theme.bar_width + theme.window_gap))}";
        width = "500";
        text = builtins.readFile ./conky.txt;
    };
    laptop = {
        minimum_height = "${toString (768 - (theme.bar_width + theme.window_gap))}";
        width = "450";
        text = builtins.readFile ./conky_laptop.txt;
    };

    selectedConfig = if personal.DESK_NAME == "laptop" then laptop else desktop;
in
{
    services.conky = {
        enable = true;

        package = pkgs.conky.override {
            waylandSupport = true;
        };

        extraConfig = ''
            conky.config = {
                alignment = 'top_left',
                gap_x = ${toString theme.window_gap},
                gap_y = ${toString (theme.bar_width + theme.window_gap)},
                minimum_height = ${selectedConfig.minimum_height},
                minimum_width = ${selectedConfig.width},
                maximum_width = ${selectedConfig.width},
                background = false,       
                border_width = 1,
                own_window = true,
                own_window_class = 'Conky',
                own_window_type = 'normal',
                font = '${theme.font}:size=11',
                font1 = '${theme.font}:size=11',
                color1 = '#${theme.colors.l_white}',                        -- accent
                color2 = '#${theme.colors.l_pink}',
                color3 = '#${theme.colors.l_magenta}',
                own_window_transparent = false,            -- transparency
                own_window_argb_visual = true,             -- transparency
                own_window_argb_value = 170,               -- transparency [0 -255]
                own_window_hints = 'undecorated,sticky,below,skip_taskbar,skip_pager',
                -- own_window_colour = '#121214',             -- bg color [comment to full transparency]
                own_window_colour = '#${theme.colors.black}',
                default_color = 'white',                   -- default colors
                default_outline_color = 'white',           -- default colors
                default_shade_color = 'white',             -- default colors
                double_buffer = true,                      -- removes flickering
                draw_borders = false,                      -- borders (window)
                draw_graph_borders = true,                 -- borders (graphs)
                draw_outline = false,                      -- border (text)
                draw_shades = false,                       -- shades
                extra_newline = false,                     -- extra newline at the end when writing to stdout
                -- other
                update_interval = 0.5,
                cpu_avg_samples = 4,
                net_avg_samples = 4,
                no_buffers = true,
                out_to_console = false,
                out_to_ncurses = false,
                out_to_stderr = false,
                -- out_to_x = true,
                show_graph_range = false,
                show_graph_scale = false,
                stippled_borders = 0,
                uppercase = false,
                use_spacer = 'none',
                use_xft = true
            }

            conky.text = [[
                ${selectedConfig.text}
            ]]
        '';
    };
}
