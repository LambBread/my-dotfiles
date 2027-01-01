{
    pkgs,
    inputs,
    theme,
    ...
}:
{
    programs.librewolf = {
        enable = true;
        policies = {
            ExtensionSettings = {
                # "graffiti-bold-colorway@mozilla.org" = {
                #     install_url = "https://addons.mozilla.org/firefox/downloads/file/4066272/graffiti_bold-2.1.xpi";
                #     installation_mode = "force_installed";
                #     private_browsing = true;
                # };
                "{4c421bb7-c1de-4dc6-80c7-ce8625e34d24}" = {
                    install_url = "https://addons.mozilla.org/firefox/downloads/file/4769138/load_reddit_images_directly-1.9.xpi";
                    installation_mode = "force_installed";
                    private_browsing = true;
                };
                "helloyanis@ageverif-bypass" = {
                    install_url = "https://addons.mozilla.org/firefox/downloads/file/4995911/age_verification_bypass-1.2.1.xpi";
                    installation_mode = "force_installed";
                    private_browsing = true;
                };
                "{88ebde3a-4581-4c6b-8019-2a05a9e3e938}" = {
                    install_url = "https://addons.mozilla.org/firefox/downloads/file/4779333/hide_youtube_shorts-1.11.0.xpi";
                    installation_mode = "force_installed";
                    private_browsing = true;
                };

            };
        };
        profiles.default = {
            id = 0;
            name = "default";
            isDefault = true;

            userChrome =
                builtins.replaceStrings
                    [ "412853" "9768b6" "bc9ed0" "9768b5" "ece3d5" "0c1315" ]
                    [
                        "${theme.colors.black}"
                        "${theme.colors.magenta}"
                        "${theme.colors.l_magenta}"
                        "${theme.colors.m_magenta}"
                        "${theme.colors.l_white}"
                        "${theme.colors.black_alt}"
                    ]
                    (builtins.readFile ./userChrome.css);

            userContent =
                builtins.replaceStrings
                    [
                        "9768b6"
                        "412853"
                        "MonaspiceAr Nerd Font Mono"
                        "0c1315"
                        "ece3d5"
                        "cfb793"
                        "bc9ed0"
                        "d07271"
                        "discordCss"
                        "6ba1db"
                        "9fd356"
                        "e0de4b"
                        "9768b5"
                        "245b97"
                        "649226"
                        "f08533"
                        "ece3d4"
                        "ff00ff"
                        "00ffff"
                        "aa00aa"
                        "770077"
                    ]
                    [
                        "${theme.colors.magenta}"
                        "${theme.colors.black}"
                        "${theme.font}"
                        "${theme.colors.black_alt}"
                        "${theme.colors.l_white}"
                        "${theme.colors.white}"
                        "${theme.colors.l_magenta}"
                        "${theme.colors.l_red}"
                        theme.resources.discordCss
                        "${theme.colors.l_blue}"
                        "${theme.colors.l_green}"
                        "${theme.colors.l_yellow}"
                        "${theme.colors.m_magenta}"
                        "${theme.colors.blue}"
                        "${theme.colors.green}"
                        "${theme.colors.red}"
                        "${theme.colors.m_white}"
                        "${theme.colors.l_pink}"
                        "${theme.colors.l_cyan}"
                        "${theme.colors.pink}"
                        "${theme.colors.black_pink}"
                    ]
                    (builtins.readFile ./userContent.css);

            settings = {
                "extensions.autoDisableScopes" = 0;
                "privacy.resistFingerprinting" = false;
                "privacy.fingerprintingProtection" = true;
                "privacy.fingerprintingProtection.overrides" = "+AllTargets,-CSSPrefersColorScheme";

                "privacy.sanitize.sanitizeOnShutdown" = true;
                "privacy.clearOnShutdown.cookies" = false;
                "privacy.clearOnShutdown.offlineApps" = false;
                "privacy.clearOnShutdown_v2.cookiesAndStorage" = false;
                "privacy.cookie.lifetimePolicy" = 0;
                "privacy.clearOnShutdown.history" = true;
                "privacy.clearOnShutdown.downloads" = true;
                "privacy.clearOnShutdown_v2.browsingHistoryAndDownloads" = true;

                "webgl.disabled" = false;
                "layers.acceleration.disabled" = false;
                "gfx.webrender.all" = true;
                "toolkit.legacyUserProfileCustomizations.stylesheets" = true;
                "browser.toolbars.bookmarks.visibility" = "always";
                "browser.bookmarks.showOtherBookmarks" = true;
                "devtools.debugger.remote-enabled" = true;
                "devtools.chrome.enabled" = true;
                "browser.tabs.inTitlebar" = 2;
            };

            extensions = {
                packages = with inputs.firefox-addons.packages.${pkgs.stdenv.hostPlatform.system}; [
                    ublock-origin
                    bitwarden
                    darkreader
                    sponsorblock
                    dearrow
                    return-youtube-dislikes
                    ghostery
                    indie-wiki-buddy
                ];
            };
        };
    };
}
