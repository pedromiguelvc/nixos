{
  programs.direnv = {
    enable = true;
    nix-direnv.enable = true;
    enableZshIntegration = true;

    config = {
      global = {
        strict_env = true;
        load_dotenv = true;
        hide_env_diff = true;
        warn_timeout = "10s";
      };
    };
  };

}
