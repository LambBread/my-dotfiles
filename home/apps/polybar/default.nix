{
    theme,
    personal,
    ...
}:
let
    centerWidth = 200;
    rightWidth = 600;
    desktop = rec {
        right-modules = "temperature cpu filesystem memory";
        left-modules = "network proton-status tray pulseaudio bluetooth-battery";
        width = (1920 - (2 * theme.window_gap)); # 1920 - 24
        interface-type = "wired";
        label-connected = "%{T3}󰈀%{T1} %local_ip%";
        format-connected = "";
        disconnected-symbol = "󰈂";
        leftWidth = 500;
        centerOffset = ((leftWidth + theme.window_gap) + (width - rightWidth) - centerWidth) / 2;
        #flyOffset =
        #    (colors.window_gap + leftWidth) - (((flyWidth - centerOffset + colors.window_gap + leftWidth)) / 2);
        flyOffset = (theme.window_gap);
        flyTwoOffset = (width - rightWidth);
        #flyTwoOffset =
        #    (centerOffset + centerWidth) + ((width - rightWidth - centerOffset - centerWidth - flyWidth) / 2);
    };
    laptop = rec {
        right-modules = "battery cpu filesystem memory";
        left-modules = "network proton-status tray pulseaudio bluetooth-battery";
        width = (1366 - (2 * theme.window_gap)); # 1366 - 24
        interface-type = "wireless";
        label-connected = "%local_ip%";
        format-connected = "format-connected = %{T3}<ramp-signal>%{T1} <label-connected>";
        disconnected-symbol = "󰤮";
        leftWidth = 450;
        centerOffset = ((leftWidth + theme.window_gap) + (width - rightWidth) - centerWidth) / 2;
        flyOffset = (theme.window_gap);
        flyTwoOffset = (width - rightWidth);
        #flyOffset =
        #    (colors.window_gap + leftWidth) - (((flyWidth - centerOffset + colors.window_gap + leftWidth)) / 2);
        #flyTwoOffset = (width - rightWidth) + ((centerOffset + centerWidth) - (flyOffset + flyWidth));
    };
    selectedConfig = if personal.DESK_NAME == "desktop" then desktop else laptop;

in
{

    xdg.configFile."gsimplecal/config".text = ''
        show_week_numbers = 1
        mainwindow_yoffset = ${toString (theme.bar_width + theme.window_gap + 2)}
    '';
    xdg.configFile."polybar/config.ini".text = ''
        include-file = ~/.config/polybar/modules/modules.ini

        [bar/center]
        background = ''${colors.black}
        foreground = ''${colors.l-white}
        font-0 = "${theme.font}:size=10:weight=bold"
        font-1 = "${theme.font}:size=18:weight=bold;3"
        font-2 = "${theme.font}:size=14:weight=bold;2"
        font-3 = "${theme.font}:size=6"
        font-4 = "${theme.emoji_font}:size=18:scale=8;2"
        font-5 = "${theme.font}:size=24:weight=bold;5"
        modules-center = date
        underline-size = 2
        padding = 2
        height = ${toString theme.bar_width}
        width = ${toString centerWidth}
        module-margin-left = 1
        module-margin-right = 1
        radius = ${toString theme.corner_radius}
        offset-y = ${toString theme.window_gap}
        offset-x = ${toString selectedConfig.centerOffset}
        # (leftWidth + window_gap + width - rightWidth) - centerWidth / 2 -

        [bar/left]
        background = ''${colors.black}
        foreground = ''${colors.l-white}
        font-0 = "${theme.font}:size=10:weight=bold"
        font-1 = "${theme.font}:size=18:weight=bold;3"
        font-2 = "${theme.font}:size=14:weight=bold;2"
        font-3 = "${theme.font}:size=6"
        font-4 = "${theme.emoji_font}:size=18:scale=8;2"
        font-5 = "${theme.font}:size=24:weight=bold;5"
        modules-center = ${selectedConfig.left-modules}
        underline-size = 2
        padding = 2
        height = ${toString theme.bar_width}
        width = ${toString selectedConfig.leftWidth}
        module-margin-left = 1
        module-margin-right = 1
        radius = ${toString theme.corner_radius}
        offset-y = ${toString theme.window_gap}
        offset-x = ${toString theme.window_gap}

        [bar/right]
        background = ''${colors.black}
        foreground = ''${colors.l-white}
        font-0 = "${theme.font}:size=10:weight=bold"
        font-1 = "${theme.font}:size=18:weight=bold;3"
        font-2 = "${theme.font}:size=14:weight=bold;2"
        font-3 = "${theme.font}:size=6"
        font-4 = "${theme.emoji_font}:size=18:scale=8;2"
        font-5 = "${theme.font}:size=24:weight=bold;5"
        modules-center = ${selectedConfig.right-modules}
        underline-size = 2
        padding = 2
        height = ${toString theme.bar_width}
        width = ${toString rightWidth}
        module-margin-left = 2
        module-margin-right = 2
        radius = ${toString theme.corner_radius}
        offset-y = ${toString theme.window_gap}
        offset-x = ${toString (selectedConfig.width - rightWidth)}


        [bar/fly-two]
        background = ''${colors.black}
        foreground = ''${colors.l-white}
        font-0 = "${theme.font}:size=10:weight=bold"
        font-1 = "${theme.font}:size=18:weight=bold;3"
        font-2 = "${theme.font}:size=14:weight=bold;2"
        font-3 = "${theme.font}:size=6"
        font-4 = "${theme.emoji_font}:size=18:scale=8;2"
        font-5 = "${theme.font}:size=24:weight=bold;5"
        modules-center = media
        underline-size = 2
        padding = 2
        height = ${toString theme.bar_width}
        width = ${toString rightWidth}
        module-margin-left = 2
        module-margin-right = 0
        radius = ${toString theme.corner_radius}
        offset-y = ${toString (theme.bar_width + (2 * theme.window_gap))}
        offset-x = ${toString (selectedConfig.flyTwoOffset)}
        #override-redirect = true

        [bar/fly]
        background = ''${colors.black}
        foreground = ''${colors.l-white}
        font-0 = "${theme.font}:size=10:weight=bold"
        font-1 = "${theme.font}:size=18:weight=bold;3"
        font-2 = "${theme.font}:size=14:weight=bold;2"
        font-3 = "${theme.font}:size=6"
        font-4 = "${theme.emoji_font}:size=18:scale=8;2"
        font-5 = "${theme.font}:size=24:weight=bold;5"
        modules-center = weather bspwm
        underline-size = 2
        padding = 2
        height = ${toString theme.bar_width}
        width = ${toString selectedConfig.leftWidth}
        module-margin-left = 2
        module-margin-right = 0
        radius = ${toString theme.corner_radius}
        offset-y = ${toString (theme.bar_width + (2 * theme.window_gap))}
        offset-x = ${toString (selectedConfig.flyOffset)}
        #override-redirect = true



        [bar/top]
        background = ''${colors.black}
        foreground = ''${colors.l-white}
        font-0 = "${theme.font}:size=10:weight=bold"
        font-1 = "${theme.font}:size=18:weight=bold;3"
        font-2 = "${theme.font}:size=14:weight=bold;2"
        font-3 = "${theme.font}:size=6"
        font-4 = "${theme.emoji_font}:size=18:scale=8;2"
        font-5 = "${theme.font}:size=24:weight=bold;5"
        modules-right = ${selectedConfig.right-modules}
        modules-left = ${selectedConfig.left-modules}
        modules-center = date
        underline-size = 2
        padding = 2
        height = ${toString theme.bar_width}
        width = ${toString selectedConfig.width}
        module-margin-left = 1
        module-margin-right = 1
        radius = ${toString theme.corner_radius}
        offset-y = ${toString theme.window_gap}
        offset-x = ${toString theme.window_gap}

        [module/network]
        type = internal/network
        interface-type = ${selectedConfig.interface-type}
        interval = 10.0
        ramp-signal-0 = 󰤟
        ramp-signal-1 = 󰤢
        ramp-signal-2 = 󰤥
        ramp-signal-3 = 󰤨
        ${selectedConfig.format-connected}
        label-connected = ${selectedConfig.label-connected}
        label-disconnected = %{T3}${selectedConfig.disconnected-symbol}%{T1} %{F#${theme.colors.white}}Disconnected
    '';

    xdg.configFile."polybar/scripts/batteryremaining.sh".text =
        builtins.replaceStrings
            [
                "cfb793"
                "d07271"
                "bc9ed0"
                "9fd356"
            ]
            [
                "${theme.colors.white}"
                "${theme.colors.l_red}"
                "${theme.colors.l_magenta}"
                "${theme.colors.l_green}"
            ]
            (builtins.readFile ./scripts/batteryremaining.sh);

    xdg.configFile."polybar/scripts/proton-status.sh".text = ''
        #!/bin/sh

        if protonvpn status | grep -q 'Connected'; then
            echo '%{F#${theme.colors.l_green}}%{F-}' 
        else
            echo '%{F#${theme.colors.l_red}}%{F-}'
        fi
    '';

    xdg.configFile."polybar/scripts/toggle-proton.sh".text = ''
        #!/bin/sh

        if protonvpn status | grep -q 'Connected'; then
            protonvpn disconnect
        else
            protonvpn connect
        fi
    '';
    xdg.configFile."polybar/scripts/cmus-polybar.sh".source = ./scripts/cmus-polybar.sh;
    xdg.configFile."polybar/scripts/cmus-polybar.sh".executable = true;
    xdg.configFile."polybar/scripts/batteryremaining.sh".executable = true;
    xdg.configFile."polybar/scripts/proton-status.sh".executable = true;
    xdg.configFile."polybar/scripts/toggle-proton.sh".executable = true;

    xdg.configFile."polybar/modules/commonmods.ini".source = ./modules/commonmods.ini;

    xdg.configFile."polybar/modules/modules.ini".text = ''
        include-file = ~/.config/polybar/modules/commonmods.ini
           
        [colors]
        black = #aa${theme.colors.black}
        black-alt = #aa${theme.colors.black_alt}
        red = #${theme.colors.red}
        magenta = #aa${theme.colors.magenta}
        white = #${theme.colors.white}
        blue = #aa${theme.colors.blue}
        l-red = #${theme.colors.l_red}
        l-green = #${theme.colors.l_green}
        l-blue = #${theme.colors.l_blue}
        l-magenta = #${theme.colors.l_magenta}
        l-white = #${theme.colors.l_white}
        m-magenta = #aa${theme.colors.m_magenta}

        [module/weather]
        type = custom/script
        exec = curl -s "wttr.in/${personal.LOCATION.lat},${personal.LOCATION.lon}?format=%20%c%t&m"
        interval = 1800
        exec-if = ping -c 1 wttr.in
        click-left = xdg-open "${personal.WEATHER_LINK}"



    '';
}
