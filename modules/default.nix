{
    pkgs,
    theme,
    personal,
    ...
}:
{
    imports = [
        ./clean.nix
        ./pkgs.nix
        ./bspwm.nix
        ./nixvim
        ./plymouth
    ];

    nix.settings.experimental-features = [
        "nix-command"
        "flakes"
    ];
    # Allow unfree packages
    nixpkgs.config.allowUnfree = true;

    networking.hostName = "${personal.HOST_NAME}"; # Define your hostname.

    # Set your time zone.
    time.timeZone = "America/Vancouver";
    i18n.defaultLocale = "en_CA.UTF-8";

    # Configure keymap in X11
    services.xserver.xkb = {
        layout = "us";
        variant = "";
    };

    # setup kvantum
    qt = {
        enable = true;
        platformTheme = "qt5ct";
        style = "kvantum";
    };

    # Bootloader.
    boot.loader.systemd-boot.enable = true;
    boot.loader.efi.canTouchEfiVariables = true;
    boot.kernel.sysctl = {
        "vm.swappiness" = 150;
        "vm.watermark_boost_factor" = 0;
        "vm.watermark_scale_factor" = 125;
        "vm.page-cluster" = 0;
    };

    boot.kernelParams = [
        "quiet"
        "splash"
        "boot.shell_on_fail"
        "loglevel=3"
        "rd.systemd.show_status=false"
        "rd.udev.log_level=3"
        "vt.global_cursor_default=0"
        "udev.log_priority=3"
    ];

    # boot.initrd.systemd.enable = true;

    zramSwap = {
        enable = true;
        algorithm = "zstd";
        memoryPercent = 100;
        priority = 100;
    };
    systemd.oomd.enable = true;

    # nix.settings.auto-optimise-store = true;

    systemd.tmpfiles.rules = [
        "L+ /srv/background.png - - - - ${theme.resources.processedBackground}"
    ];

    xdg.portal = {
        enable = true;
        extraPortals = [ pkgs.xdg-desktop-portal-gtk ];
        config.common = {
            default = [ "gtk" ];
            "org.freedesktop.impl.portal.FileChooser" = [ "gtk" ];
            "org.freedesktop.impl.portal.Settings" = [ "gtk" ];
        };
    };
    # Some programs need SUID wrappers, can be configured further or are
    # started in user sessions.
    # programs.mtr.enable = true;
    programs.gnupg.agent = {
        enable = true;
        enableSSHSupport = true;
    };

    hardware.bluetooth = {
        enable = true;
        powerOnBoot = true;
    };
    programs.dconf.enable = true;

    # Enable networking
    networking.networkmanager.enable = true;
    programs.nm-applet.enable = true;
    networking.firewall.checkReversePath = false;

    programs.appimage.enable = true;
    programs.appimage.binfmt = true;
    security.polkit.enable = true;
    security.polkit.enablePkexecWrapper = true;
    services.blueman.enable = true;
    services.dbus.enable = true;
    services.envfs.enable = true;
    services.greenclip.enable = true;
    services.gnome.gnome-keyring.enable = true;
    services.gvfs.enable = true;
    services.tumbler.enable = true;
    services.udisks2.enable = true;
    services.pipewire = {
        enable = true;
        alsa.enable = true;
        alsa.support32Bit = true;
        pulse.enable = true;
    };
    services.pulseaudio = {
        enable = false;
        support32Bit = false;
        package = pkgs.pulseaudioFull;
    };

    security.pam.services.lightdm.enableGnomeKeyring = true;
    # services.dbus.packages = [ pkgs.diodon pkgs.zeitgeist ];
    hardware.graphics.enable = true;
    hardware.graphics.enable32Bit = true;
    environment.sessionVariables = {
        TERMINAL = "ghostty";
        GTK_USE_PORTAL = "1";
        # QT_QPA_PLATFORMTHEME = "kvantum";
        # QT_STYLE_OVERRIDE = "kvantum";
        # XCURSOR_THEME = "Adwaita";
    };
    xdg.terminal-exec.settings = {
        default = [ "com.mitchellh.ghostty.desktop" ];
    };
}
