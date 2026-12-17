{
    theme,
    ...
}:
{
    imports = [
        ./thunar.nix
        ./xdg.nix
    ];
    gtk = {
        enable = true;
        font = {
            name = "${theme.font}";
            size = 11;
        };
        colorScheme = "dark";
        theme.name = "${theme.gtk_theme}";
        iconTheme.name = "${theme.icon_theme}";
        cursorTheme.name = "${theme.cursor_theme}";
    };

    xdg.configFile."gtk-3.0/custom_colors.css".text = ''

        @define-color custom-col-black #${theme.colors.black};
        @define-color custom-col-blue #${theme.colors.blue};
        @define-color custom-col-magenta #${theme.colors.magenta};
        @define-color custom-col-white #${theme.colors.white};
        @define-color custom-col-l-black #${theme.colors.l_black};
        @define-color custom-col-l-magenta #${theme.colors.l_magenta};
        @define-color custom-col-l-white #${theme.colors.l_white};
        @define-color custom-col-m-magenta #${theme.colors.m_magenta};
        @define-color thunar-colour shade(@custom-col-blue, 0.85);
        @define-color dark-thunar-colour shade(@thunar-colour, 0.85);
        @define-color black-thunar-colour shade(@thunar-colour, 0.6);
        @define-color theme_selected_bg_color @custom-col-magenta;
        @define-color theme_selected_fg_color @custom-col-l-white;
        @define-color theme_unfocused_selected_bg_color @custom-col-magenta;
        @define-color theme_base_color @custom-col-black;
        @define-color theme_text_color @custom-col-l-white;
        @define-color theme_fg_color @custom-col-l-white;
        @define-color theme_bg_color @custom-col-black;
    '';
    home.sessionVariables = {
        GTK_THEME = "${theme.gtk_theme}";
    };
    home.file.".themes/${theme.gtk_theme}".source =
        "${theme.gtk_theme_pkg}/share/themes/${theme.gtk_theme}";
    xdg.configFile."gtk-3.0/gtk.css".text =
        builtins.replaceStrings
            [ "MonaspiceAr Nerd Font Mono" "16px" ]
            [
                "${theme.font}"
                "${toString theme.corner_radius}px"
            ]
            (builtins.readFile ./gtk.css);
    #xdg.configFile."gtk-3.0/thunar.css".source = ./gtk-3.0/thunar.css;
}
