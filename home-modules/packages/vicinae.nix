{
  programs.vicinae = {
    enable = true;
    systemd = {
      enable = true;
      autoStart = true; # default: false
    };
    settings = {
      close_on_focus_loss = true;
      consider_preedit = true;
      pop_to_root_on_close = true;
      favicon_service = "twenty";
      search_files_in_root = true;
      font = {
        normal = {
          size = 12;
          family = "Maple Nerd Font";
        };
      };
      theme = {
        light = {
          name = "vicinae-light";
          icon_theme = "default";
        };
        dark = {
          name = "tokyo-night-custom";
          icon_theme = "default";
        };
      };
      launcher_window = {
        opacity = 0.90;
      };

      keybinding = "vim";
    };

    themes.tokyo-night-custom = {
      meta = {
        version = 1;
        name = "Tokyo Night Custom";
        description = "Tokyo Night palette to match tmux and the terminal";
        variant = "dark";
        inherits = "vicinae-dark";
      };
      colors.core = {
        background = "#1a1b26";
        foreground = "#c0caf5";
        accent = "#7aa2f7";
      };
    };
  };
}
