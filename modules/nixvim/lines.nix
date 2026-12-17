{
    theme,
    ...
}:
{
    programs.nixvim.plugins = {
        bufferline = {
            enable = true;
            settings.options.color_icons = true;
            settings.options.themeable = true;
            settings.options.separator_style = "slant";
            settings.highlights = {
                fill.fg = "#${theme.colors.magenta}";
                buffer_visible.fg = "#${theme.colors.magenta}";
                background.fg = "#${theme.colors.magenta}";
                buffer_selected = {
                    fg = "#${theme.colors.l_magenta}";
                    bg = "#${theme.colors.black_alt}";
                };
                separator_visible.fg = "#${theme.colors.magenta}";
                separator.fg = "#${theme.colors.magenta}";
                separator_selected.fg = "#${theme.colors.l_magenta}";
                close_button_visible.fg = "#${theme.colors.magenta}";
                close_button.fg = "#${theme.colors.magenta}";
                close_button_selected.fg = "#${theme.colors.l_magenta}";
                trunc_marker.fg = "#${theme.colors.magenta}";
                duplicate = {
                    fg = "#${theme.colors.magenta}";
                    bg = "#${theme.colors.black_alt}";
                    italic = true;
                };
                duplicate_visible = {
                    fg = "#${theme.colors.magenta}";
                    bg = "#${theme.colors.black_alt}";
                    italic = true;
                };
                duplicate_selected = {
                    fg = "#${theme.colors.l_magenta}";
                    bg = "#${theme.colors.black_alt}";
                    italic = true;
                };
                modified = {
                    fg = "#${theme.colors.magenta}";
                    bg = "#${theme.colors.l_white}";
                };
                modified_visible = {
                    fg = "#${theme.colors.magenta}";
                    bg = "#${theme.colors.l_white}";
                };
                modified_selected = {
                    fg = "#${theme.colors.l_magenta}";
                    bg = "#${theme.colors.l_white}";
                };

            };
        };
        lualine = {
            enable = true;
            settings.options = {
                theme = {
                    normal = {
                        a = {
                            fg = "#${theme.colors.black_alt}";
                            bg = "#${theme.colors.magenta}";
                            gui = "bold";
                        };
                        c = {
                            fg = "#${theme.colors.l_white}";
                            bg = "#${theme.colors.black_alt}";
                        };
                    };
                    insert = {
                        a = {
                            fg = "#${theme.colors.black_alt}";
                            bg = "#${theme.colors.white}";
                            gui = "bold";
                        };
                        c = {
                            fg = "#${theme.colors.l_white}";
                            bg = "#${theme.colors.black_alt}";
                        };
                    };
                    visual = {
                        a = {
                            fg = "#${theme.colors.black_alt}";
                            bg = "#${theme.colors.l_red}";
                            gui = "bold";
                        };
                        c = {
                            fg = "#${theme.colors.l_white}";
                            bg = "#${theme.colors.black_alt}";
                        };
                    };
                    replace = {
                        a = {
                            fg = "#${theme.colors.black_alt}";
                            bg = "#${theme.colors.red}";
                            gui = "bold";
                        };
                        c = {
                            fg = "#${theme.colors.l_white}";
                            bg = "#${theme.colors.black_alt}";
                        };
                    };
                    command = {
                        a = {
                            fg = "#${theme.colors.black_alt}";
                            bg = "#${theme.colors.l_blue}";
                            gui = "bold";
                        };
                        c = {
                            fg = "#${theme.colors.l_white}";
                            bg = "#${theme.colors.black_alt}";
                        };
                    };
                    terminal = {
                        a = {
                            fg = "#${theme.colors.black_alt}";
                            bg = "#${theme.colors.l_blue}";
                            gui = "bold";
                        };
                        c = {
                            fg = "#${theme.colors.l_white}";
                            bg = "#${theme.colors.black_alt}";
                        };
                    };
                };
            };
        };
    };
}
