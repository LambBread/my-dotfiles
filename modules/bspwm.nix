{ theme, ... }:
{
    services.displayManager = {
        defaultSession = "none+bspwm";
    };
    services.xserver = {
        enable = true;

        displayManager.lightdm = {
            enable = true;
            background = "${theme.resources.processedBackground}";
            greeters.gtk = {
                enable = true;
                theme.name = "${theme.gtk_theme}";
                iconTheme.name = "${theme.icon_theme}";
                cursorTheme.name = "${theme.cursor_theme}";
                extraConfig = ''
                    font-name = ${theme.font} 12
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
