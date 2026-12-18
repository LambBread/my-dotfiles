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

    colors = rec {
        black_alt = pkgs.lib.removePrefix "#" (inputs.nix-colorizer.hex.darken "#${l_magenta}" 0.5);
        black = pkgs.lib.removePrefix "#" (inputs.nix-colorizer.hex.darken "#${l_magenta}" 0.4);
        m_magenta = pkgs.lib.removePrefix "#" (inputs.nix-colorizer.hex.darken "#${magenta}" 0.15);
        magenta = utils.makeDarkShade "#${l_magenta}";
        pink = utils.makeDarkShade "#${l_pink}";
        #black_pink = pkgs.lib.removePrefix "#" (inputs.nix-colorizer.hex.darken "#${l_pink}" 0.4);
        green = utils.makeDarkShade "#${l_green}";
        yellow = utils.makeDarkShade "#${l_yellow}";
        blue = utils.makeDarkShade "#${l_blue}";
        white = utils.makeDarkShade "#${l_white}";
        m_white = pkgs.lib.removePrefix "#" (inputs.nix-colorizer.hex.darken "#${l_white}" 0.15);
        l_red = utils.makeLightShade "#${red}";
        l_cyan = utils.makeLightShade "#${cyan}";
        l_magenta = "bc9ed0";
        l_pink = "f5a9b8";
        red = "B8401F";
        cyan = "5bcefa";
        #l_black = "72647c";
        l_black = utils.makeGrayWithBlack "#${black}";
        l_green = "9fd356";
        l_yellow = "e0de4b";
        l_blue = "6ba1db";
        l_white = "ece3d5";
    };

    gtk_theme = "Qogir-Dark";
    icon_theme = "Rowaita-Lavender-Dark";
    cursor_theme = "Simp1e-Adw-Dark";
    qt_theme = "ArcDark";
    font = "MonaspiceAr Nerd Font Mono";
    emoji_font = "Noto Color Emoji";
    gtk_theme_pkg =
        (inputs.qogir-theme-fork.lib.mkTheme {
            black = "#${colors.black}";
            red = "#${colors.red}";
            magenta = "#${colors.magenta}";
            l_red = "#${colors.l_red}";
            l_green = "#${colors.l_green}";
            l_white = "#${colors.l_white}";
        }).${pkgs.stdenv.hostPlatform.system};
    icon_theme_pkg =
        (inputs.rowaita-icon-theme.lib.mkTheme {
            magenta = "#${colors.magenta}";
            l_magenta = "#${colors.l_magenta}";
            l_white = "#${colors.l_white}";
            black_alt = "#${colors.black_alt}";
        }).${pkgs.stdenv.hostPlatform.system};
    cursor_theme_pkg = pkgs.simp1e-cursors;
    qt_theme_pkg =
        (inputs.arc-kde-fork.lib.mkTheme {
            black_alt = "#${colors.black_alt}";
            black = "#${colors.black}";
            m_magenta = "#${colors.m_magenta}";
            magenta = "#${colors.magenta}";
            l_magenta = "#${colors.l_magenta}";
            l_white = "#${colors.l_white}";
            white = "#${colors.white}";
        }).${pkgs.stdenv.hostPlatform.system};
    font_pkg = pkgs.nerd-fonts.monaspace;
    emoji_font_pkg = pkgs.noto-fonts-color-emoji;
    window_gap = 12;
    corner_radius = 12;
    border_width = 2;
    bar_width = 32;
    resources = rec {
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
                  - "#${colors.black_alt}"
                  - "#${colors.black}"
                  - "#${colors.m_magenta}"
                  - "#${colors.magenta}"  
                  - "#${colors.l_magenta}"  
                  - "#${colors.l_black}" 
                  - "#${colors.l_red}"  
                  - "#${colors.l_green}"  
                  - "#${colors.l_yellow}"  
                  - "#${colors.l_blue}"  
                  - "#${colors.l_cyan}" 
                  - "#${colors.l_white}"
                  - "#${colors.l_pink}"
                  - "#${colors.pink}"'';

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
                    "${colors.black_alt}"
                    "${colors.black}"
                    "${colors.m_magenta}"
                    "${colors.magenta}"
                    "${colors.l_magenta}"
                    "${colors.l_white}"
                    "${colors.white}"
                    "${colors.l_red}"
                    "${toString corner_radius}px"
                ]
                (builtins.readFile ./res/discord.css);
    };

    utils = rec {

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

        hexToRgbStr =
            hexStr: separator:
            let
                rgb = hexToRgb hexStr;
            in
            "${toString rgb.r}${separator}${toString rgb.g}${separator}${toString rgb.b}";

        makeGrayWithBlack =
            hexCode:
            let
                inOklch = inputs.nix-colorizer.hex.to.oklch hexCode;
                saturated = inOklch // {
                    C = inOklch.C - 0.06;
                };
            in
            pkgs.lib.removePrefix "#"
            (
                inputs.nix-colorizer.oklch.to.hex (inputs.nix-colorizer.oklch.lighten saturated 0.3)
            );

        ansiBackground = 
            color:
            "48;2;${hexToRgbStr "#${color}" ";"}";

        ansiForeground = 
            color:
            "38;2;${hexToRgbStr "#${color}" ";"}";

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

    };
}
