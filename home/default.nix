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
        ./apps/bspwm
        ./apps/conky
        ./apps/dunst
        ./apps/fastfetch
        ./apps/gtk
        ./apps/kitty
        ./apps/librewolf
        ./apps/picom
        ./apps/polybar
        ./apps/rofi
        ./git.nix
        ./qt.nix
        ./tmux.nix
        ./xdg.nix
    ];
    home.packages = with pkgs; [
        ungoogled-chromium

        vlc
        gimp
        inkscape

        tty-clock
        cmus
        xpad

        ristretto
        atril

        freecad
        blender
        orca-slicer

        simplescreenrecorder
        prismlauncher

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

    services.xsettingsd = {
        enable = true;
        settings = {
            "Net/ThemeName" = "${theme.gtk_theme}";
            "Net/IconThemeName" = "${theme.icon_theme}";
            "Gtk/CursorThemeName" = "${theme.cursor_theme}";
            "Gtk/FontName" = "${theme.font} 11";
        };
    };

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
