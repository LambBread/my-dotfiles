{
    theme,
    ...
}:
{

    xdg.configFile."rofi/config.rasi".text =
        builtins.replaceStrings
            [
                "412853"
                "9768b6"
                "ece3d5"
                "border-radius: 16px"
                "MonaspiceAr Nerd Font Mono"
                "Rowaita-Lavender-Dark"
            ]
            [
                "${theme.colors.black}"
                "${theme.colors.magenta}"
                "${theme.colors.l_white}"
                "border-radius: ${toString theme.corner_radius}px"
                "${theme.font}"
                "${theme.icon_theme}"
            ]
            (builtins.readFile ./config.rasi);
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
