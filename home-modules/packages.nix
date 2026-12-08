{ pkgs, ... }:

{
  home.packages = with pkgs; [
    nvd
    bat
    btop
    curl
    eza
    fd
    jq
    gh
    glow
    ripgrep
    trash-cli
    wl-clipboard
    gcc
    gnumake
    yazi
    procps
    wlogout
    fastfetch
    cliphist
    libnotify
    hypridle
    hyprlock
    hyprpaper
    hyprshot
    hyprtoolkit
  ];
}
