{ ... }:

{
  programs.atuin = {
    enable = true;
    enableZshIntegration = true;
    daemon.enable = true;

    flags = [ "--disable-up-arrow" ];
    settings = {
      style = "compact";
      inline_height = 20;
      search_mode = "fuzzy";
      filter_mode = "global";
      workspaces = true;
      keymap_mode = "vim-insert";
      enter_accept = false;
      auto_sync = false;
      update_check = false;

      tmux = {
        enabled = true;
        width = "70%";
        height = "50%";
      };
    };
  };
}
