{
  aspects,
  inputs,
  ...
}: {
  flake.nixosConfigurations.h-laptop = inputs.nixpkgs.lib.nixosSystem {
    modules = with aspects; [
      base

      # Host values (modules/hosts/common.nix)
      {
        networking.hostName = "h-laptop";
        nixy = {
          username = "creeper";
          git = {
            name = "Creeper";
            email = "52399455+Thecreeper55@users.noreply.github.com";
          };
        };
      }

      #inputs.disko.nixosModules.disko

      # System
      impermanence
      nvidia # CHANGEME: Remove this line if you don't have an Nvidia GPU
      audio
      bluetooth
      fonts
      lanzaboote # CHANGEME: Replace with systemd-boot if you don't want to setup secure boot
      # eusbguard # Rules in ./_configuration.nix
      wooting
      netbird

      # Desktop
      tuigreet
      autologin # Skip first TUIGreet login, use LUKS password to unlock the keyring
      gui # sway, desktop, helium, gui apps

      # Programs
      tui # shell, git, nvim, cli tools...
      cyber # offensive security toolbox
      git-signing # CHANGEME: Change the key or remove this line
      steam

      # Host-specific
      ./_disko.nix
      ./_configuration.nix
    ];
  };
}
