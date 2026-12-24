{config, ...}: {
  imports = [
    # CHANGEME: You should probably remove those things:
    #./_secrets

    ./_hardware-configuration.nix
  ];

  # User side: features add their files through hjem.extraModules, this is what's host-specific
  hjem.users.${config.nixy.username} = {
    enable = true;

    environment.sessionVariables = {
      # CHANGEME: Related to the GPU, the first one renders (symlinks from the udev rules below)
      WLR_DRM_DEVICES = "/dev/dri/amd-igpu:/dev/dri/nvidia-dgpu";
    };

    # Screens
    xdg.config.files."kanshi/config".text = let
      laptop = ''output "BOE 0x0B7D Unknown" enable mode 2560x1440@240Hz position 0,0 scale 1'';
    in ''
      profile undocked {
        ${laptop}
      }

      profile docked {
        ${laptop}
        output "AOC U34G2G1 0x00000E06" enable mode 3440x1440@99.982Hz position 2560,0 scale 1
      }
    '';
  };

  # Stable names for the GPUs: cardN numbers change between boots
  # CHANGEME: PCI addresses from `ls -l /dev/dri/by-path/`
  services.udev.extraRules = ''
    SUBSYSTEM=="drm", KERNEL=="card*", KERNELS=="0000:05:00.0", SYMLINK+="dri/amd-igpu"
    SUBSYSTEM=="drm", KERNEL=="card*", KERNELS=="0000:01:00.0", SYMLINK+="dri/nvidia-dgpu"
  '';

  # User password
  users.users.${config.nixy.username}.hashedPassword = "$y$j9T$IkE9chTznb2XfK6GU5Rnu/$iOOTOEvQfIoSbBHqXc7M51Ui5xrBwnny3AEpK7vm9y4"; # CHANGEME: This is my password

  # USB devices allowed on this machine
  services.usbguard = {
    rules = ''
      allow id 13fd:5900 name "External"
      
    '';
  };

  # Don't touch this
  system.stateVersion = "26.05";
}
