{ config, pkgs, ... }:

{
  # ===== BASH =====
  programs.bash = {
    enable = true;

    # Bash aliases
    shellAliases = {
      # System management
      rebuild = "sudo nixos-rebuild switch --flake ~/.config/nixos#ornagates";
      update = "sudo nixos-rebuild switch --flake ~/.config/nixos#ornagates --upgrade";
      rtest = "sudo nixos-rebuild test --flake ~/.config/nixos#ornagates";

      # Modern CLI alternatives
      ls = "eza --icons";
      ll = "eza -la --icons";
      tree = "eza --tree --icons";
      cat = "bat";

      # Git shortcuts
      gs = "git status";
      ga = "git add";
      gc = "git commit";
      gp = "git push";

      # NVIDIA offloading untuk menjalankan app dengan GPU NVIDIA
      nvidia-run = "nvidia-offload";

      # Misc
      ff = "fastfetch";
      clr = "clear";
    };

    # Bash initialization
    bashrcExtra = ''
      # Custom prompt
      #PS1='\[\033[01;32m\][\u]\[\033[00m\]:\[\033[01;34m\]\w\[\033[00m\]\ '
      #PS1='\[\033[01;32m\][\u]\[\033[00m\]\[\033[01;34m\][\w]\[\033[00m\]: ' # [xos][~]:
      PS1='\[\033[01;32m\][\u@\[\033[01;33m\]\w\[\033[01;32m\]]\[\033[01;37m\]: ' # [xos@~]:

      # Enable vi mode (optional, hapus jika tidak suka)
      # set -o vi

      # History configuration
      export HISTSIZE=10000
      export HISTFILESIZE=10000
      export HISTCONTROL=ignoredups:erasedups

      # Append to history instead of overwrite
      shopt -s histappend
    '';
  };
}
