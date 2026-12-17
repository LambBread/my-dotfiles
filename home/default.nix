{
    config,
    pkgs,
    theme,
    personal,
    ...
}:
{

    imports = [
        ./apps/bash
        ./apps/conky
        ./apps/ghostty
        ./apps/gtk
        ./apps/bspwm
        ./apps/librewolf
        ./apps/polybar
        ./apps/qt.nix
        ./apps/git.nix
    ];
    home.packages = with pkgs; [
        ungoogled-chromium

        vlc
        gimp
        inkscape

        ristretto
        atril

        kitty

        freecad
        blender
        orca-slicer

        simplescreenrecorder
        prismlauncher
        hyfetch
        blesh
        tty-clock
        cmus
        cowsay

    ];
    home.activation.makeDirectories = ''
        run mkdir -p ${config.home.homeDirectory}/Pictures/wallpaper
        run ln -sf /srv/background.png \
        ${config.home.homeDirectory}/Pictures/wallpaper/wallpaper.png
    '';

    programs.equibop = {
        enable = true;
        equicord.settings = {
            useQuickCss = true;
        };
    };
    xdg.configFile."equibop/settings/quickCss.css".text = theme.resources.discordCss;

    services.gnome-keyring = {
        enable = true;
        components = [
            "pkcs11"
            "secrets"
            "ssh"
        ];
    };

    services.blueman-applet.enable = true;
    services.polkit-gnome.enable = true;
    services.xsettingsd = {
        enable = true;
        settings = {
            "Net/ThemeName" = "${theme.gtk_theme}";
            "Net/IconThemeName" = "${theme.icon_theme}";
            "Gtk/CursorThemeName" = "${theme.cursor_theme}";
            "Gtk/FontName" = "${theme.font} 11";
        };
    };

    xdg.configFile."gsimplecal/config".text = ''
        show_week_numbers = 1
        mainwindow_yoffset = ${toString (theme.bar_width + theme.window_gap + 2)}
    '';

    services.gammastep = {
        enable = true;
        temperature = {
            day = 6400;
            night = 3600;
        };
        provider = "manual";
        settings.general = {
            adjustment-method = "randr";
        };
        latitude = "${personal.LOCATION.lat}";
        longitude = "${personal.LOCATION.lon}";
        tray = true;
    };

}
