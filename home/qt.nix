{ theme, ... }:
let
    qtctSettings = {
        Appearance = {
            style = "kvantum";
            standard_dialogs = "default";
            icon_theme = "${theme.icon_theme}";
        };
        Fonts = {
            general = "\"${theme.font},11,-1,5,50,0,0,0,0,0\"";
            fixed = "\"${theme.font},11,-1,5,50,0,0,0,0,0\"";
        };
    };
in
{
    qt = {
        enable = true;
        platformTheme.name = "qtct";
        style.name = "kvantum";
        qt5ctSettings = qtctSettings;
        qt6ctSettings = qtctSettings;
    };

    home.pointerCursor = {
        enable = true;
        name = "${theme.cursor_theme}";
        package = theme.cursor_theme_pkg;
        size = 24;
        gtk.enable = true;
        x11.enable = true;
    };

    xdg.configFile."Kvantum/${theme.qt_theme}".source = "${theme.qt_theme_pkg}/share/Kvantum/ArcDark";
    xdg.configFile."Kvantum/kvantum.kvconfig".text = ''
        [General]
        theme=${theme.qt_theme}
    '';

}
