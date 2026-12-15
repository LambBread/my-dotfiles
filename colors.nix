{ pkgs, inputs, ... }:
rec {
    # typical

    #black = "412853";
    #red = "f08533";
    #green = "659226";
    #yellow = "aeac1e";
    # magenta = "9768b6";
    # cyan = "03ad91";
    # white = "cfb793";
    #blue = "245b97";
    # black_alt = "0c1315"; # old black

    black_alt = pkgs.lib.removePrefix "#" (inputs.nix-colorizer.hex.darken "#${l_magenta}" 0.5);
    black = pkgs.lib.removePrefix "#" (inputs.nix-colorizer.hex.darken "#${l_magenta}" 0.4);
    m_magenta = pkgs.lib.removePrefix "#" (inputs.nix-colorizer.hex.darken "#${magenta}" 0.15);
    magenta = makeDarkShade "#${l_magenta}";
    pink = makeDarkShade "#${l_pink}";
    black_pink = pkgs.lib.removePrefix "#" (inputs.nix-colorizer.hex.darken "#${l_pink}" 0.4);
    green = makeDarkShade "#${l_green}";
    yellow = makeDarkShade "#${l_yellow}";
    blue = makeDarkShade "#${l_blue}";
    white = makeDarkShade "#${l_white}";
    m_white = pkgs.lib.removePrefix "#" (inputs.nix-colorizer.hex.darken "#${l_white}" 0.15);
    l_red = makeLightShade "#${red}";
    l_cyan = makeLightShade "#${cyan}";
    l_magenta = "bc9ed0";
    l_pink = "f5a9b8";
    red = "B8401F";
    cyan = "5bcefa";
    l_black = "72647c";
    l_green = "9fd356";
    l_yellow = "e0de4b";
    l_blue = "6ba1db";
    l_white = "ece3d5";

    # vga

    # black = "000000";
    # red = "aa0000";
    # green = "00aa00";
    # yellow = "aa5500";
    # blue = "0000aa";
    # magenta = "aa00aa";
    # cyan = "00aaaa";
    # white = "aaaaaa";
    # l_black = "555555";
    # l_red = "ff5555";
    # l_green = "55ff55";
    # l_yellow = "ffff55";
    # l_blue = "5555ff";
    # l_magenta = "ff55ff";
    # l_cyan = "55ffff";
    # l_white = "ffffff";
    # black_alt = "000000";

    # vscode

    # black = "000000";
    # red = "cd3131";
    # green = "0dbc79";
    # yellow = "e5e510";
    # blue = "2472c8";
    # magenta = "bc3fbc";
    # cyan = "11a8cd";
    # white = "e5e5e5";
    # l_black = "666666";
    # l_red = "f14c4c";
    # l_green = "23d187";
    # l_yellow = "f5f543";
    # l_blue = "3b8eea";
    # l_magenta = "d670d6";
    # l_cyan = "29d8b8";
    # l_white = "e5e5e5";
    # black_alt = "000000";

    theme = "Qogir-Dark";
    icon_theme = "Rowaita-Lavender-Dark";
    cursor_theme = "Simp1e-Adw-Dark";
    qt_theme = "ArcDark";
    theme_pkg =
        (inputs.qogir-theme-fork.lib.mkTheme {
            black = "#${black}";
            red = "#${red}";
            magenta = "#${magenta}";
            l_red = "#${l_red}";
            l_green = "#${l_green}";
            l_white = "#${l_white}";
        }).${pkgs.stdenv.hostPlatform.system};
    icon_pkg =
        (inputs.rowaita-icon-theme.lib.mkTheme {
            magenta = "#${magenta}";
            l_magenta = "#${l_magenta}";
            l_white = "#${l_white}";
            black_alt = "#${black_alt}";
        }).${pkgs.stdenv.hostPlatform.system};
    cursor_pkg = pkgs.simp1e-cursors;
    qt_pkg =
        (inputs.arc-kde-fork.lib.mkTheme {
            black_alt = "#${black_alt}";
            black = "#${black}";
            m_magenta = "#${m_magenta}";
            magenta = "#${magenta}";
            l_magenta = "#${l_magenta}";
            l_white = "#${l_white}";
            white = "#${white}";
        }).${pkgs.stdenv.hostPlatform.system};
    font = "MonaspiceAr Nerd Font Mono";
    emoji_font = "Noto Color Emoji";
    window_gap = 12;
    corner_radius = 12;
    border_width = 2;
    bar_width = 32;
    nixLogo = ./res/nix-logo.png;
    nixUwuLogo = ./res/nixuwu.png;
    backgroundImg = pkgs.fetchurl {
        # https://www.reddit.com/r/VaporwaveAesthetics/comments/1t9j5ya/blue_city/
        # url = "https://i.redd.it/szhyd7ryld0h1.png";
        # sha256 = "1dgsza18k6n5jjkphzzwyrg3sqdy1ln6smnvh724x15n9yflx9ff";

        # https://www.reddit.com/r/wallpapers/comments/1w3h8ik/starry_sky_2560x1440/
        url = "https://i.redd.it/liz4vv6ybqmh1.jpeg";
        hash = "sha256-VmrZZLi8wRW14kL7nCcmr7uCn0567ZIpv39u/H/oHBI=";

        # https://www.reddit.com/r/wallpapers/comments/1vmryqi/reflection_of_a_thousand_blossoms/
        # url = "https://i.redd.it/bmlzwcuym0jh1.jpeg";
        # sha256 = "sha256-xkC47XmheqYp8kIyixn+3WFIkGW2AP5jSfUNRa+ZrZs=";
    };

    processedBackground =
        pkgs.runCommand "processed-background.png"
            {
                nativeBuildInputs = [ pkgs.gowall ];
            }
            ''
                export HOME=$NIX_BUILD_TOP
                mkdir -p $HOME/.config/gowall
                cp ${gowallTheme} $HOME/.config/gowall/config.yml
                gowall convert ${backgroundImg} --output $out -t my-custom --preview false
            '';
    gowallTheme = pkgs.writeText "gowall-config.yml" ''
        themes:
          - name: "my-custom"
            colors:
              - "#${black_alt}"
              - "#${black}"
              - "#${m_magenta}"
              - "#${magenta}"  
              - "#${l_magenta}"  
              - "#${l_black}" 
              - "#${l_red}"  
              - "#${l_green}"  
              - "#${l_yellow}"  
              - "#${l_blue}"  
              - "#${l_cyan}" 
              - "#${l_white}"
              - "#${black_pink}"
              - "#${l_pink}"
              - "#${pink}"'';

    discordCss =
        builtins.replaceStrings
            [
                "MonaspiceAr Nerd Font Mono"
                "0c1315"
                "412853"
                "9768b5"
                "9768b6"
                "bc9ed0"
                "ece3d5"
                "cfb793"
                "d07271"
                "16px"
            ]
            [
                "${font}"
                "${black_alt}"
                "${black}"
                "${m_magenta}"
                "${magenta}"
                "${l_magenta}"
                "${l_white}"
                "${white}"
                "${l_red}"
                "${toString corner_radius}px"
            ]
            (builtins.readFile ./res/discord.css);

    hexMap = {
        "0" = 0;
        "1" = 1;
        "2" = 2;
        "3" = 3;
        "4" = 4;
        "5" = 5;
        "6" = 6;
        "7" = 7;
        "8" = 8;
        "9" = 9;
        "a" = 10;
        "b" = 11;
        "c" = 12;
        "d" = 13;
        "e" = 14;
        "f" = 15;
        "A" = 10;
        "B" = 11;
        "C" = 12;
        "D" = 13;
        "E" = 14;
        "F" = 15;
    };

    hexPairToInt =
        pair:
        let
            char1 = builtins.substring 0 1 pair;
            char2 = builtins.substring 1 1 pair;
        in
        (hexMap.${char1} or 0) * 16 + (hexMap.${char2} or 0);

    # conversion function
    hexToRgb =
        hexStr:
        let
            conved = inputs.nix-colorizer.hex.to.srgb hexStr;
        in
        {
            r = builtins.floor (conved.r * 256);
            g = builtins.floor (conved.g * 256);
            b = builtins.floor (conved.b * 256);
        };
    #hexStr:
    #let
    #    # strip leading '#' if present
    #    cleanHex =
    #        if builtins.substring 0 1 hexStr == "#" then
    #            builtins.substring 1 (builtins.stringLength hexStr - 1) hexStr
    #        else
    #            hexStr;
    #in
    #{
    #    r = hexPairToInt (builtins.substring 0 2 cleanHex);
    #    g = hexPairToInt (builtins.substring 2 2 cleanHex);
    #    b = hexPairToInt (builtins.substring 4 2 cleanHex);
    #};

    hexToRgbStr =
        hexStr: separator:
        let
            rgb = hexToRgb hexStr;
        in
        "${toString rgb.r}${separator}${toString rgb.g}${separator}${toString rgb.b}";

    makeDarkShade =
        hexCode:
        let
            inOklch = inputs.nix-colorizer.hex.to.oklch hexCode;
            saturated = inOklch // {
                C = inOklch.C + 0.03;
            };
        in
        pkgs.lib.removePrefix "#" (
            inputs.nix-colorizer.oklch.to.hex (inputs.nix-colorizer.oklch.darken saturated 0.15)
        );
    makeLightShade =
        hexCode:
        let
            inOklch = inputs.nix-colorizer.hex.to.oklch hexCode;
            saturated = inOklch // {
                C = inOklch.C - 0.03;
            };
        in
        pkgs.lib.removePrefix "#" (
            inputs.nix-colorizer.oklch.to.hex (inputs.nix-colorizer.oklch.lighten saturated 0.15)
        );
}
