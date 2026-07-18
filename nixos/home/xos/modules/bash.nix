{ config, pkgs, ... }:

{
  programs.bash = {
    enable = true;
    shellAliases = {
      nix-rebuild = "sudo nixos-rebuild switch --flake ~/.config/nixos#ornagates";
      nix-update = "sudo nixos-rebuild switch --flake ~/.config/nixos#ornagates --upgrade";
      nix-test = "sudo nixos-rebuild test --flake ~/.config/nixos#ornagates";
      nix-dry-build = "sudo nixos-rebuild dry-build --flake ~/.config/nixos#ornagates";
      nix-gc = "nix-collect-garbage -d && nix store optimise";
      nix-rollback = "sudo nixos-rebuild switch --rollback";
      nix-delete-generations = "sudo nix-env --delete-generations old -p /nix/var/nix/profiles/system";
      nix-system-generations = "nixos-rebuild list-generations";
      nix-system-update = "cd ~/.config/nixos && sudo nix flake update && cd && nix-update";

      ls = "eza --icons";
      ll = "eza -la --icons";
      tree = "eza --tree --icons";
      cat = "bat";

      gs = "git status";
      ga = "git add";
      gc = "git commit";
      gp = "git push";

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
