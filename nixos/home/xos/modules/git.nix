{ config, pkgs, ... }:

{
  programs.git = {
    enable = true;
    settings = {
      user.name = "yachzu";
      user.email = "ashilcontact@gmail.com";
      init.defaultBranch = "main";
      pull.rebase = false;
    };
  };
}
