{ pkgs, ... }:
{
    services.tumbler.enable = true;
    programs.thunar = {
        enable = true;
        plugins = with pkgs; [
            thunar-archive-plugin
            thunar-volman
        ];
    };
    nixpkgs.overlays = [
        (final: prev: {
            thunar-archive-plugin = prev.thunar-archive-plugin.overrideAttrs (old: {
                postInstall = (old.postInstall or "") + ''
                    mkdir -p $out/libexec/thunar-archive-plugin
                    cp ${final.xarchiver}/libexec/thunar-archive-plugin/xarchiver.tap $out/libexec/thunar-archive-plugin/
                '';
            });
        })
    ];
}
