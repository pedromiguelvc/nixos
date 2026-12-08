{
  programs.fzf = {
    enable = true;
    enableZshIntegration = true;
    tmux.enableShellIntegration = true;
    historyWidget.command = ""; # Atuin owns Ctrl-R
  };
}
