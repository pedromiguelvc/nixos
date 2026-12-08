{
  programs.tuicr = {
    enable = true;

    settings = {
      theme = "tokyo-night-storm";
      diff_view = "unified";
      ignore_whitespace = false;
      appearance = "system";
      mouse = true;
      leader = ";";
      editor = "nvim";
      comment_vim = false;
      relative_line_numbers = true;
      show_pr_checks = true;
      no_update_check = true;
      q_quits = true;

      comment_types = [
        {
          id = "note";
          label = "question";
          definition = "ask for clarification";
          color = "yellow";
        }
        {
          id = "suggestion";
          definition = "possible improvement";
          color = "blue";
        }
        {
          id = "change";
          definition = "change the code to what the comment address";
          color = "red";
        }
        {
          id = "paise";
          definition = "positive feedback";
          color = "green";
        }
      ];
    };
  };
}
