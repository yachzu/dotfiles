{ config, pkgs, ... }:
{
  # ===== GIT =====
  programs.git = {
    enable = true;
    settings = {
      user.name = "Your Name";  # Ganti dengan nama kamu
      user.email = "your.email@example.com";  # Ganti dengan email kamu
      init.defaultBranch = "main";
      pull.rebase = false;
    };
  };
}
