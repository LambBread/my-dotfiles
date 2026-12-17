{
    theme,
    ...
}:
{
    xdg.configFile."ghostty/shaders" = {
        source = ./shaders;
        recursive = true;
    };
    programs.ghostty = {
        enable = true;
        themes = {
            my-custom = {
                background = "${theme.colors.black}";
                foreground = "${theme.colors.l_white}";
                cursor-color = "${theme.colors.l_pink}";
                selection-background = "${theme.colors.black}";
                selection-foreground = "${theme.colors.l_white}";
                palette = [
                    "0=${theme.colors.black}"
                    "1=${theme.colors.red}"
                    "2=${theme.colors.green}"
                    "3=${theme.colors.yellow}"
                    "4=${theme.colors.blue}"
                    "5=${theme.colors.magenta}"
                    "6=${theme.colors.cyan}"
                    "7=${theme.colors.white}"
                    "8=${theme.colors.l_black}"
                    "9=${theme.colors.l_red}"
                    "10=${theme.colors.l_green}"
                    "11=${theme.colors.l_yellow}"
                    "12=${theme.colors.l_blue}"
                    "13=${theme.colors.l_magenta}"
                    "14=${theme.colors.l_cyan}"
                    "15=${theme.colors.l_white}"
                ];
            };
        };
        settings = {
            font-family = "${theme.font}";
            font-family-bold = "${theme.font}";
            font-family-italic = "${theme.font}";
            font-family-bold-italic = "${theme.font}";
            font-size = 12;
            working-directory = "home";
            window-inherit-working-directory = false;
            background-opacity = 0.67;
            window-decoration = "server";
            window-padding-x = builtins.floor (1.5 * theme.window_gap);
            window-padding-y = builtins.floor (1.5 * theme.window_gap);

            custom-shader = [
                "shaders/cursor_warp.glsl"
                "shaders/bloom.glsl"
            ];
            theme = "my-custom";
        };
    };
}
