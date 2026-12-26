{
    pkgs,
    theme,
    ...
}:
{
    home.packages = with pkgs; [
        blesh
        cowsay
    ];
    home.file.".dircolors".source = ./.dircolors;
    home.file.".blerc".source = ./.blerc;
    # xdg.configFile."fastfetch" = {
    #     source = ./fastfetch;
    #     recursive = true;
    # };
    programs.bash = {
        enable = true;
        enableCompletion = true;
        shellAliases = {
            ".." = "cd ..";
            "cdu" = "cd ..";
            "..." = "cd ../..";
            "cdp" = "cd -";
            "-" = "cd -";
            "vim" = "nvim";
            "py3" = "python3";
            "clear" = "reset";
            "ls" = "ls -a --color=auto";
            "grep" = "grep --color=auto";
            "sl" = "ls -a --color=auto";
            "fetch" = "hyfetch";
            "ffetch" = "fastfetch";
            #"fastfetch" = "printf '\\n' && fastfetch";
            "rm" = "rm -v";
            "cp" = "cp -v";
            "mv" = "mv -v";
            "btw" = "echo \"I use NixOS btw\"";
            "nrs" = "sudo nixos-rebuild switch --flake /etc/nixos/#desktop";
            "nrsl" = "sudo nixos-rebuild switch --flake /etc/nixos/#laptop";
            "ncg" = "sudo nix-collect-garbage";
        };
        initExtra = ''
            eval "$(dircolors -b ~/.dircolors)"
            PS1='\[\033[00;${theme.utils.ansiForeground "${theme.colors.pink}"}m\]\
            \[\033[00;01;${theme.utils.ansiBackground "${theme.colors.pink}"}m\] \u\
            \[\033[00;105;${theme.utils.ansiForeground "${theme.colors.pink}"}m\]\[\033[00;01;105m\] \w \
            \[\033[00;95;45m\]\[\033[35;${theme.utils.ansiBackground "${theme.colors.m_magenta}"}m\]\
            \[\033[${theme.utils.ansiForeground "${theme.colors.m_magenta}"};40m\]\
            \[\033[30;${theme.utils.ansiBackground "${theme.colors.black_alt}"}m\]\
            \[\033[${theme.utils.ansiForeground "${theme.colors.black_alt}"};106m\]\
            \[\033[00;01;03;106;30m\]  \A\[\033[00;96m\] \[\033[00m\] '

            if [[ $- == *i* ]]; then
                source ${pkgs.blesh}/share/blesh/ble.sh
                fetch
                printf "\033]66;s=2;$(btw)\a\n\n"
                # btw | cowsay -f tux
            fi
        '';
    };
}
