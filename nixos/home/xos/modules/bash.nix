{ config, pkgs, ... }:

{
  programs.bash = {
    enable = true;

    shellAliases = {
      rebuild = "sudo nixos-rebuild switch --flake ~/.config/nixos#ornagates";
      update = "sudo nixos-rebuild switch --flake ~/.config/nixos#ornagates --upgrade";
      rtest = "sudo nixos-rebuild test --flake ~/.config/nixos#ornagates";

      ls = "eza --icons";
      ll = "eza -la --icons";
      tree = "eza --tree --icons";
      cat = "bat";

      gs = "git status";
      ga = "git add";
      gc = "git commit";
      gp = "git push";

      nvidia-run = "nvidia-offload";

      ff = "fastfetch";
      clr = "clear";
    };

    bashrcExtra = ''
      PS1='\[\033[01;32m\][\u@\[\033[01;33m\]\w\[\033[01;32m\]]\[\033[01;37m\]: '

      export HISTSIZE=10000
      export HISTFILESIZE=10000
      export HISTCONTROL=ignoredups:erasedups

      shopt -s histappend
    '';
  };
}
