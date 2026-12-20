{
    theme,
    ...
}:
{
    services.dunst = {
        enable = true;
        settings = {
            global = {
                icon_theme = "${theme.icon_theme}";
                enable_recursive_icon_lookup = true;
                background = "#${theme.colors.black}";
                font = "${theme.font} 12";
                frame_width = 0;
                sort = true;
                padding = 6;
                horizontal_padding = 12;
                transparency = 33;
                alignment = "center";
                timeout = 5;
            };
        };
    };
}
