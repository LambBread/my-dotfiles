{
    config,
    personal,
    ...
}:
{
    programs.ssh = {
        enable = true;
        enableDefaultConfig = false;
        settings = {
            "github.com" = {
                HostName = "github.com";
                User = "git";
                IdentityFile = "~/.ssh/gh_key2";
                IdentitiesOnly = "yes";
            };
        };
    };

    programs.git = {
        enable = true;
        settings = {
            user = {
                name = "${personal.USERNAME}";
                email = "${personal.EMAIL}";
                signingkey = "${config.home.homeDirectory}/.ssh/gh_key.pub";
            };
            signing = {
                key = "${config.home.homeDirectory}/.ssh/gh_key.pub";
                signByDefault = true;
                format = "ssh";
            };
            commit = {
                gpgSign = true;
            };
            gpg = {
                format = "ssh";
            };
        };
    };

}
