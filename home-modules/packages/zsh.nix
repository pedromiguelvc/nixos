{
  pkgs,
  ...
}:

{
  home.file.".config/zsh".source = ./config/zsh;

  programs.zsh = {
    enable = true;

    enableCompletion = true;
    autosuggestion.enable = true;
    syntaxHighlighting.enable = true;
    historySubstringSearch.enable = true;

    shellAliases = {
      nr = "nix run";
      ne = "nix eval";
      nd = "nix develop --command zsh";
      nu = "nix flake update";

      ls = "eza --icons --group-directories-first";
      ll = "eza -lh --icons --group-directories-first";
      la = "eza -lha --icons --group-directories-first";

      tree = "eza --tree --icons";
      cat = "bat --paging=never";

      ".." = "cd ..";
      "..." = "cd ../..";
      "...." = "cd ../../..";

      rm = "trash-put";
      v = "nvim";
      t = "tmux attach || tmux";
      tl = "tmux ls";
      tk = "tmux kill-session -t";
      tks = "tmux kill-server";

      gs = "git status -s";
      gss = "git status";
      gc = "git commit -m";
      gp = "git push";
      gsh = "git stash";
      gl = "git pull";
      glm = "git pull origin $(git_main_branch)";
      gk = "git checkout";
      glgg = "git log --oneline --graph --all --decorate";
      gdff = "git diff --output-indicator-new='+' --output-indicator-old='-'";

      # docker
      d = "docker";
      dl = "docker logs";
      dc = "docker compose";
      dcu = "docker compose up";
      dcub = "docker compose up --build";
      dcd = "docker compose down";
      dp = ''docker ps --format "table {{.Status}}\t{{.ID}}\t{{.Names}}"'';
      dpp = ''docker ps --format "table {{.Status}}\t{{.ID}}\t{{.Names}}\t{{.Ports}}"'';
      dpa = ''docker ps -a --format "table {{.Status}}\t{{.ID}}\t{{.Names}}"'';
    };

    shellGlobalAliases = {
      J = "| jq";
      C = "| wl-copy";
      G = "| rg";
      NUL = "> /dev/null 2>&1";
      NT = "; notify_done"; # defined in functions.zsh
    };

    oh-my-zsh = {
      enable = true;

      plugins = [
        "git"
        "docker"
        "docker-compose"
        "aws"
        "tmux"
      ];

    };

    initContent = ''
      source ~/.config/zsh/functions.zsh
    '';
  };
}
