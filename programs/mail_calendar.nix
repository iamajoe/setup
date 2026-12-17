{ pkgs, userConfig, ... }:

let
  inherit (userConfig) username homeDir;
in
{
  # environment.systemPackages = [
  #   herdr.packages.${userConfig.system}.default
  # ];
}
