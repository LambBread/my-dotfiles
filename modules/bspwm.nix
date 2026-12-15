{ colors, ... }:
{
    services.displayManager = {
        defaultSession = "none+bspwm";
    };
    services.xserver = {
        enable = true;

        displayManager.lightdm = {
            enable = true;
            background = "${colors.processedBackground}";
            greeters.gtk = {
                enable = true;
                theme.name = "${colors.theme}";
                iconTheme.name = "${colors.icon_theme}";
                cursorTheme.name = "${colors.cursor_theme}";
                extraConfig = ''
                    font-name = ${colors.font} 12
                    clock-format = %Y-%m-%d %H:%M:%S
                '';
            };
            extraConfig = ''
                logind-check-graphical=true
                [LightDM]
                minimum-vt=7

            '';
        };
        windowManager.bspwm = {
            enable = true;
        };
    };
    systemd.services."getty@tty7".enable = false;
}
