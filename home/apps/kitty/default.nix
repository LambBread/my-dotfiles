{ theme, ... }:
{

    programs.kitty = {
        enable = true;
        font = {
            name = "${theme.font}";
            size = 12;
        };
        shellIntegration.mode = "disabled";

        settings = {
            confirm_os_window_close = 0;
            cursor_trail = 10;
            cursor_trail_start_threshold = 0;
            cursor_trail_decay = "0.1 0.3";
            window_padding_width = builtins.floor (1.5 * theme.window_gap);
            background_opacity = "0.67";
            background = "#${theme.colors.black}";
            foreground = "#${theme.colors.l_white}";
            selection_background = "#${theme.colors.black}";
            selection_foreground = "#${theme.colors.l_white}";
            cursor = "#${theme.colors.l_pink}";
            cursor_text_color = "#${theme.colors.black}";
            color0 = "#${theme.colors.black}";
            color1 = "#${theme.colors.red}";
            color2 = "#${theme.colors.green}";
            color3 = "#${theme.colors.yellow}";
            color4 = "#${theme.colors.blue}";
            color5 = "#${theme.colors.magenta}";
            color6 = "#${theme.colors.cyan}";
            color7 = "#${theme.colors.white}";
            color8 = "#${theme.colors.l_black}";
            color9 = "#${theme.colors.l_red}";
            color10 = "#${theme.colors.l_green}";
            color11 = "#${theme.colors.l_yellow}";
            color12 = "#${theme.colors.l_blue}";
            color13 = "#${theme.colors.l_magenta}";
            color14 = "#${theme.colors.l_cyan}";
            color15 = "#${theme.colors.l_white}";
        };
    };
}
