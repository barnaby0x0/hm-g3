{ pkgs, ... }:
{
  home.username = "user";
  home.homeDirectory = "/home/user";
  home.stateVersion = "26.05";

  imports = [
    ./user/flatpak.nix
    ./user/noctalia.nix
  ];

  my.user.git = {
    name = "Victor";
    email = "victor@mail.net";
  };

  my.programs = {
    brave.enable = true;
    firefox.enable = true;
    zsh.enable = true;
    terminator.enable = true;
    vim.enable = true;
    codium.enable = true;
  };

  # Override binds
  my.programs.niri.extraBinds = {
    "Mod+A" = {
      _props = {
        repeat = false;
        hotkey-overlay-title = "Overview";
      };
      toggle-overview = { };
    };
  };

  # Taille du curseur (méthode qui fonctionne)
  home.pointerCursor = {
    enable = true;
    name = "Adwaita";
    package = pkgs.adwaita-icon-theme;
    size = 24;
    gtk.enable = true;
    x11.enable = true;
  };

  # Et éventuellement
  # dconf.settings."org/gnome/desktop/interface" = {
  #   cursor-theme = "Adwaita";
  #   cursor-size = 24;
  # };

  home.packages = with pkgs; [
    home-manager
    nixfmt-tree
    mpvpaper
    mpv
    socat
    unzip
  ];

}
