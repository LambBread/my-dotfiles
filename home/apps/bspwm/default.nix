{
    theme,
    personal,
    ...
}:
let
    desktop = {
        monitors = {
            "${builtins.elemAt personal.MONITORS 0}" = [
                "󰇊"
                "󰇋"
                "󰇌"
                "󰇍"
                "󰇎"
                "󰇏"
            ];
            "${builtins.elemAt personal.MONITORS 1}" = [
                "󱅊"
                "󱅋"
                "󱅌"
                "󱅍"
                "󱅎"
                "󱅏"
            ];
        };
        extra = ''
            xset +dpms
            xset dpms 300 300 300
            xrandr --output ${builtins.elemAt personal.MONITORS 0} --primary --output \
            ${builtins.elemAt personal.MONITORS 1} --right-of ${builtins.elemAt personal.MONITORS 0}
            xmodmap ~/.Xmodmap
            pgrep -x greenclip || greenclip daemon &
            pkill conky
            (sleep 5; xdo lower -N Conky) &
            pgrep -x polybar || ~/.config/sxhkd/polybarlaunch.sh
            feh --bg-fill ~/Pictures/wallpaper/wallpaper.png
            nm-applet &
            pgrep xpad || xpad &
            protonvpn connect &
        '';
    };
    laptop = {
        monitors = {
            "${builtins.elemAt personal.MONITORS 0}" = [
                "󰇊"
                "󰇋"
                "󰇌"
                "󰇍"
                "󰇎"
                "󰇏"
                "󱅊"
                "󱅋"
                "󱅌"
                "󱅍"
                "󱅎"
                "󱅏"
            ];
        };
        extra = ''
            xset +dpms
            xset dpms 300 300 300
            xmodmap ~/.Xmodmap
            pgrep -x greenclip || greenclip daemon &
            pkill conky
            (sleep 5; xdo lower -N Conky) &
            pgrep -x polybar || ~/.config/sxhkd/polybarlaunch.sh
            feh --bg-fill ~/Pictures/wallpaper/wallpaper.png
            nm-applet &
            pgrep -x xpad || xpad &
        '';
    };
    monitors = if personal.DESK_NAME == "desktop" then desktop.monitors else laptop.monitors;
    extraConfigEarly = if personal.DESK_NAME == "desktop" then desktop.extra else laptop.extra;
in
{
    imports = [
        ./sxhkd.nix
    ];
    services.blueman-applet.enable = true;
    services.polkit-gnome.enable = true;
    xsession.windowManager.bspwm = {
        enable = true;
        inherit monitors;
        inherit extraConfigEarly;
        settings = {
            border_width = theme.border_width;
            window_gap = theme.window_gap;
            split_ratio = 0.5;
            borderless_monocle = true;
            gapless_monocle = false;
            automatic_scheme = "longest_side";
            pointer_follows_focus = true;
            presel_feedback_color = "#${theme.colors.white}";
            focused_border_color = "#${theme.colors.l_pink}";
            normal_border_color = "#${theme.colors.l_black}";
            active_border_color = "#${theme.colors.magenta}";
            urgent_border_color = "#${theme.colors.l_red}";
        };
        rules = {

            "mplayer2".state = "floating";
            "Kupfer.py".focus = true;
            "Screenkey".manage = false;
            "Xfce4-panel" = {
                manage = false;
                border = false;
                layer = "above";
            };
            "Gsimplecal".sticky = true;
            "xpad" = {
                state = "floating";
                sticky = true;
                follow = false;
                layer = "below";
                focus = false;
            };
            "Conky".manage = false;
        };
        extraConfig = ''
            bspc config -m ${builtins.elemAt personal.MONITORS 0} top_padding ${
                toString (theme.bar_width + theme.window_gap)
            }
            notify-send "bspwm" "Configuration loaded";
        '';
    };

}
