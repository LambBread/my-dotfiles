{ pkgs, theme, ... }:
{

    services.flatpak.enable = true;
    services.flatpak.remotes = [
        {
            name = "flathub";
            location = "https://dl.flathub.org/repo/flathub.flatpakrepo";
        }
    ];
    services.flatpak.packages = [
        #"org.gtk.Gtk3theme.Adwaita-dark"
        #{
        #    appId = "io.github.crealityofficial.CrealityPrint";
        #    sha256 = "sha256-UKKBrSHnPHEy7SDxMBrIzHyMtN++prfWr76t5qiFbZE=";
        #    bundle = "${pkgs.fetchurl {
        #        url = "https://github.com/CrealityOfficial/CrealityPrint/releases/download/v7.3.0/CrealityPrint-Linux-flatpak_V7.3.0-Release_x86_64.flatpak";
        #        sha256 = "sha256-UKKBrSHnPHEy7SDxMBrIzHyMtN++prfWr76t5qiFbZE=";
        #    }}";
        #}
        {
            appId = "io.github.Bowserinator.LSPaint";
            sha256 = "sha256-Y549q/DpS8VVzIKortBFuJSebM+sfPRjSpiEd5hxU8Y=";
            bundle = "${pkgs.fetchurl {
                #url = "https://github.com/Bowserinator/ls-paint/releases/download/v.0.1.1/LS_Paint-0.1.1-x86_64.flatpak";
                #sha256 = "sha256-Y549q/DpS8VVzIKortBFuJSebM+sfPRjSpiEd5hxU8Y=";
                url = "https://github.com/Bowserinator/ls-paint/releases/download/v0.2.1/LS_Paint-0.2.1-x86_64.flatpak";
                sha256 = "sha256-89SvDa7bUwPfs/f1ZM7tgdLJqZ2Tpzl2uV43kFnxzbk=";
            }}";
        }
    ];

    services.flatpak.overrides.global = {
        Context = {
            filesystems = [
                "/nix/store:ro"
                "/run/current-system/sw/share/themes:ro"
                "~/.themes:ro"
                "xdg-themes:ro"
                "xdg-icons:ro"
            ];
        };
        Environment = {
            GTK_THEME = "${theme.gtk_theme}";
        };
    };
}
