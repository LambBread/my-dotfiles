{ theme, ... }:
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
    xdg.configFile."rofi/powermenu.sh".source = ./powermenu.sh;
    xdg.configFile."rofi/powermenu.sh".executable = true;
}
