{ pkgs, theme, ... }:
let
    plymouthScript = ./custom-nix-center/custom-nix-center.script;
    plymouthConfig = ./custom-nix-center/custom-nix-center.plymouth;

    customNixCenter = pkgs.stdenv.mkDerivation {
        name = "custom-nix-center";
        src = ./custom-nix-center;
        installPhase = ''
            mkdir -p $out/share/plymouth/themes/custom-nix-center
            cp ${plymouthScript} $out/share/plymouth/themes/custom-nix-center/custom-nix-center.script
            cp ${plymouthConfig} $out/share/plymouth/themes/custom-nix-center/custom-nix-center.plymouth
            cp ${theme.resources.processedBackground} $out/share/plymouth/themes/custom-nix-center/background.png
            cp ${theme.resources.nixUwuLogo} $out/share/plymouth/themes/custom-nix-center/nix-logo.png
        '';
    };
in
{
    boot.plymouth = {
        enable = true;
        theme = "custom-nix-center";
        themePackages = with pkgs; [
            nixos-bgrt-plymouth
            customNixCenter
        ];
    };
}
