{ ... }:

{
  programs.starship = {
    enable = true;
    enableZshIntegration = true;
    settings = {
      add_newline = false;
      command_timeout = 500;

      username = {
        show_always = true;
        format = "[$user]($style) ";
        style_user = "bold yellow";
        style_root = "bold red";
      };
      hostname = {
        ssh_only = true;
        format = "at [$hostname]($style) ";
        style = "bold purple";
      };

      directory = {
        format = "in [$path]($style)[$read_only]($read_only_style) ";
        style = "bold cyan";
        truncation_length = 3;
        truncation_symbol = "…/";
      };

      git_branch = {
        format = "on [$symbol$branch(:$remote_branch)]($style) ";
        style = "bold green";
        truncation_length = 32;
        truncation_symbol = "…";
      };
      git_status = {
        format = "([$all_status$ahead_behind]($style) )";
        style = "bold yellow";
        conflicted = "~\${count}";
        ahead = "⇡\${count}";
        behind = "⇣\${count}";
        diverged = "⇡\${ahead_count}⇣\${behind_count}";
        untracked = "?\${count}";
        modified = "!\${count}";
        staged = "+\${count}";
        stashed = "*\${count}";
        deleted = "-\${count}";
        renamed = "→\${count}";
      };
      git_state.format = "[\\($state( $progress_current/$progress_total)\\)]($style) ";

      nix_shell = {
        format = "via [$symbol$state]($style) ";
        style = "bold blue";
      };
      direnv = {
        disabled = false;
        format = "[$symbol]($style) ";
        loaded_msg = "";
        allowed_msg = "";
      };

      cmd_duration = {
        min_time = 3000;
        format = "took [$duration]($style)";
        style = "yellow";
      };
      jobs.format = "[$symbol$number]($style) ";

      character = {
        success_symbol = "[❯](bold green)";
        error_symbol = "[❯](bold red)";
        vimcmd_symbol = "[❮](bold green)";
        vimcmd_replace_one_symbol = "[❮](bold purple)";
        vimcmd_replace_symbol = "[❮](bold purple)";
        vimcmd_visual_symbol = "[❮](bold yellow)";
      };

      format = builtins.concatStringsSep "" [
        "$username"
        "$hostname"
        "$directory"
        "$git_branch"
        "$git_commit"
        "$git_state"
        "$git_status"
        "$nix_shell"
        "$direnv"
        "$python"
        "$nodejs"
        "$rust"
        "$golang"
        "$line_break"
        "$character"
      ];
      right_format = builtins.concatStringsSep "" [
        "$jobs"
        "$cmd_duration"
      ];
    };
  };
}
