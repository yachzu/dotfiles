{ config, pkgs, ... }:

{
  environment.systemPackages = with pkgs; [
  # just in case i need them later
  # Languages & Runtimes
    # Python
    # python3
    # python311Packages.pip
    # python311Packages.virtualenv

    # Node.js
    # nodejs_20
    # nodePackages.npm
    # nodePackages.yarn
    # nodePackages.pnpm

    # Rust
    # rustup
    # cargo

    # Go
    go

    # Java
    # jdk17
    # jdk21

  # Build tools
    # gcc
    # gnumake
    # cmake
    # ninja

  # Containers & Virtualization
    # docker
    # docker-compose
    # podman
    # podman-compose

  # Database tools
    postgresql
    # sqlite
    # dbeaver-bin

  # API & Network tools
    # postman
    # insomnia
    # httpie
    # curl

    direnv
    bun
  ];

  services = {
    postgresql.enable = true;
  };
}
