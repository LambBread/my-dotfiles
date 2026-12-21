{ theme, ... }:
{
    programs.tmux = {
        enable = true;
        terminal = "xterm-256color";
        escapeTime = 0;
        mouse = true;
        prefix = "C-a";
        baseIndex = 0;
        extraConfig = ''
            set -as terminal-overrides ",xterm*:colors=256"
            set -ag terminal-overrides ",xterm*:Tc"
            set -as terminal-features ",xterm*:RGB"
            set -g allow-passthrough on
            set -g status-style "bg=#${theme.colors.blue}"
            set -g message-style "fg=black bg=#${theme.colors.l_magenta}"
            set -g default-command "''${SHELL}"
            bind | split-window -h
            bind - split-window -v
            bind r source-file ~/.config/tmux/tmux.conf
            unbind %
            unbind '"'
        '';
    };
}
