{ config, pkgs, lib, userConfig, ... }:

let
  inherit (userConfig) username homeDir flakePath flakeName;
in
{
  environment.systemPackages = [
    pkgs.alacritty
    # rex.packages.${userConfig.system}.default
    pkgs.zsh
  ];

  system.activationScripts.alacrittyConfig.text = ''
    mkdir -p ${homeDir}/.config/alacritty
    ln -sfn ${../templates/alacritty/alacritty.toml} ${homeDir}/.config/alacritty/alacritty.toml
    chown -R ${username}:users ${homeDir}/.config/alacritty
  '';

  # system.activationScripts.rexConfig.text = ''
  #   mkdir -p ${homeDir}/.config/rex
  #   ln -sfn ${../templates/rex/rex.toml} ${homeDir}/.config/rex/rex.toml
  #   chown -R ${username}:users ${homeDir}/.config/rex
  # '';

}
