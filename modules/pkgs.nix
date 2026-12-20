{
    pkgs,
    ...
}:
# let
#     rowaita-icon-theme = pkgs.callPackage ./rowaita.nix { };
# in
{
    environment.systemPackages = with pkgs; [
        sxhkd
        xmodmap
        gsimplecal
        rofi
        feh
        conky
        picom
        dunst
        (polybar.override {
            pulseSupport = true;
        })

        gowall

        libreoffice
        hunspell
        hunspellDicts.en_CA

        xdo
        xdotool
        libnotify

        xarchiver
        baobab
        pavucontrol
        xfce4-screenshooter

        wget
        playerctl
        jq
        zip
        unzip
        p7zip
        gnutar
        gzip
        bzip2
        xz

        trash-cli
        ripgrep
        lazygit
        fd
        nixfmt

        imagemagick
        tectonic
        mermaid-cli
        ghostscript
        tree-sitter

        ffmpegthumbnailer
        #lxqt.lxqt-policykit
        polkit_gnome
        seahorse
        libsecret

        proton-vpn-cli
        proton-vpn
        dnsmasq

        pince

    ];

    programs.git.enable = true;
    services.blueman.enable = true;
    programs.nm-applet.enable = true;

    programs.steam.enable = true;
    services.gnome.games.enable = true;
}
