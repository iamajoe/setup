{ pkgs, solidcraft, userConfig, ... }:

{
  environment.systemPackages = [
    solidcraft.packages.${userConfig.system}.default
  ];
}
