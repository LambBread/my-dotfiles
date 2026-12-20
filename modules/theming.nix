{ pkgs, theme, ... }:
{
    # setup kvantum
    qt = {
        enable = true;
        platformTheme = "qt5ct";
        style = "kvantum";
    };

    environment.systemPackages = with pkgs; [
        theme.gtk_theme_pkg
        theme.icon_theme_pkg
        theme.cursor_theme_pkg
        theme.qt_theme_pkg

        libsForQt5.qtstyleplugin-kvantum
        kdePackages.qtstyleplugin-kvantum

    ];

    fonts.packages = with pkgs; [
        theme.font_pkg
        theme.emoji_font_pkg
        corefonts
    ];
}
