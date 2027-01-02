{
  inputs,
  pkgs,
  config,
  ...
}:
let
  username = "drew";
in
{
  users.users.${username} = {
    home = "/home/${username}";
    isNormalUser = true;
    description = "Drew Gingerich";
    extraGroups = [
      "networkmanager"
      "wheel"
    ];
    shell = pkgs.fish;
    initialPassword = username;
  };

  custom.backups = {
    drewData = {
      paths = [ "${config.users.users.${username}.home}/data" ];
      excludes = [ ".git" ];
    };
  };

  home-manager.users.${username} = {
    imports = [
      inputs.self.homeModules.bitwarden
      inputs.self.homeModules.cliTools
      inputs.self.homeModules.firefox
      inputs.self.homeModules.fish
      inputs.self.homeModules.git
      inputs.self.homeModules.nvim
      inputs.self.homeModules.personalSshConfig
      inputs.self.homeModules.qutebrowser
      inputs.self.homeModules.starship
      inputs.self.homeModules.wezterm
    ];

    programs.obs-studio.enable = true;

    home.packages = with pkgs; [
      limo
      mgba
      melonds
      openmw

      wineWow64Packages.waylandFull

      lm_sensors
      acpitool

      discord
      easyeffects
      inkscape
      krita
      obsidian
      signal-desktop
      tenacity
      wl-clipboard
      # zotero
    ];

    programs.home-manager.enable = true;
    home.stateVersion = "26.05";
  };
}
