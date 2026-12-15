{ colors, ... }:
let
    qtctSettings = {
        Appearance = {
            style = "kvantum";
            standard_dialogs = "default";
            icon_theme = "${colors.icon_theme}";
        };
        Fonts = {
            general = "\"${colors.font},11,-1,5,50,0,0,0,0,0\"";
            fixed = "\"${colors.font},11,-1,5,50,0,0,0,0,0\"";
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
        name = "${colors.cursor_theme}";
        package = colors.cursor_pkg;
        size = 24;
        gtk.enable = true;
        x11.enable = true;
    };

    xdg.configFile."Kvantum/${colors.qt_theme}".source = "${colors.qt_pkg}/share/Kvantum/ArcDark";
    xdg.configFile."Kvantum/kvantum.kvconfig".text = ''
        [General]
        theme=${colors.qt_theme}
    '';

}
