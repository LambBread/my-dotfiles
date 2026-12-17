{
    theme,
    ...
}:
{
    programs.nixvim.colorscheme = "vim";
    programs.nixvim.highlightOverride = {
        "Normal".fg = "#${theme.colors.l_white}";
        "Comment" = {
            fg = "#${theme.colors.l_pink}";
            italic = true;
        };
        "@constructor.cpp".link = "Function";

        "String".fg = "#${theme.colors.white}";
        "Constant".fg = "#${theme.colors.l_cyan}";
        "Character".fg = "#${theme.colors.white}";
        "Number".fg = "#${theme.colors.l_cyan}";
        "Boolean" = {
            fg = "#${theme.colors.l_cyan}";
            bold = true;
        };
        "Special".fg = "#${theme.colors.l_red}";
        "PreProc".fg = "#${theme.colors.l_magenta}";
        "Statement" = {
            fg = "#${theme.colors.l_magenta}";
            bold = true;
        };
        "Identifier".fg = "#${theme.colors.l_blue}";
        "Function".fg = "#${theme.colors.l_green}";
        "Type" = {
            fg = "#${theme.colors.l_pink}";
            bold = true;
        };
        "VertSplit".fg = "#${theme.colors.magenta}";
        "Directory".fg = "#${theme.colors.l_magenta}";
        "Pmenu" = {
            bg = "#${theme.colors.black}";
            fg = "#${theme.colors.l_white}";
        };
        "PmenuSel" = {
            bg = "#${theme.colors.magenta}";
            fg = "#${theme.colors.l_white}";
        };
        "DevIconC".fg = "#${theme.colors.l_magenta}";
        "DevIconH".fg = "#${theme.colors.magenta}";
        "DevIconNix".fg = "#${theme.colors.cyan}";
        "NeoTreeDotfile" = {
            fg = "#${theme.colors.magenta}";
            italic = true;
        };
        "NeoTreeFileStats" = {
            fg = "#${theme.colors.l_black}";
            italic = true;
        };
        "NeoTreeFileStatsHeader" = {
            fg = "#${theme.colors.l_black}";
            italic = true;
            bold = true;
        };
        "NeoTreeGitConflict" = {
            fg = "#${theme.colors.l_red}";
            bold = true;
            italic = true;
        };
        "NeoTreeGitUntracked" = {
            fg = "#${theme.colors.l_blue}";
            italic = true;
        };
        "Changed" = {
            fg = "#${theme.colors.l_yellow}";
            italic = true;
        };
        "Removed" = {
            fg = "#${theme.colors.l_red}";
            italic = true;
        };
        "Added".fg = "#${theme.colors.l_green}";
        "DiffChange".bg = "#${theme.colors.m_magenta}";
        "TodoBgTODO" = {
            bg = "#${theme.colors.l_cyan}";
            fg = "#${theme.colors.black_alt}";
            bold = true;
            italic = true;
        };
        "TodoBgFIX" = {
            bg = "#${theme.colors.red}";
            fg = "#${theme.colors.black_alt}";
            bold = true;
            italic = true;
        };
        "TodoBgHACK" = {
            bg = "#${theme.colors.l_red}";
            fg = "#${theme.colors.black_alt}";
            bold = true;
            italic = true;
        };
        "TodoBgWARN" = {
            bg = "#${theme.colors.l_red}";
            fg = "#${theme.colors.black_alt}";
            bold = true;
            italic = true;
        };
        "TodoBgTEST" = {
            bg = "#${theme.colors.l_blue}";
            fg = "#${theme.colors.black_alt}";
            bold = true;
            italic = true;
        };

        "TodoBgNOTE" = {
            bg = "#${theme.colors.l_white}";
            fg = "#${theme.colors.black_alt}";
            bold = true;
            italic = true;
        };
        "TodoBgPERF" = {
            bg = "#${theme.colors.l_green}";
            fg = "#${theme.colors.black_alt}";
            bold = true;
            italic = true;
        };
        "TodoSignTODO".fg = "#${theme.colors.l_cyan}";
        "TodoSignFIX".fg = "#${theme.colors.red}";
        "TodoSignHACK".fg = "#${theme.colors.l_red}";
        "TodoSignWARN".fg = "#${theme.colors.l_red}";
        "TodoSignTEST".fg = "#${theme.colors.l_blue}";
        "TodoSignNOTE".fg = "#${theme.colors.l_white}";
        "TodoSignPERF".fg = "#${theme.colors.l_green}";
        "Search" = {
            bg = "#${theme.colors.l_green}";
            fg = "#${theme.colors.black_alt}";
        };
        "CursorLine".bg = "#${theme.colors.black}";
        "LineNr".fg = "#${theme.colors.magenta}";
        "CursorLineNr" = {
            fg = "#${theme.colors.l_pink}";
            bold = true;
            italic = true;
        };
        "NonText".fg = "#${theme.colors.magenta}";
        "Visual" = {
            bg = "#${theme.colors.black}";
            fg = "#${theme.colors.l_white}";
        };
        "WarningMsg" = {
            fg = "#${theme.colors.l_red}";
            italic = true;
        };
        "ErrorMsg" = {
            bg = "#${theme.colors.red}";
            fg = "#${theme.colors.l_white}";
            italic = true;
            bold = true;
        };
        "Title" = {
            fg = "#${theme.colors.l_cyan}";
            bold = true;
        };
    };
}
