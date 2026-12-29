# Edit this configuration file to define what should be installed on
# your system. Help is available in the configuration.nix(5) man page, on
# https://search.nixos.org/options and in the NixOS manual (`nixos-help`).
{ config, lib, pkgs, inputs, ... }:

{
    imports =
        [ # Include the results of the hardware scan.
            ./hardware-configuration.nix
        ];

    # Use the systemd-boot EFI boot loader.
    boot.loader.systemd-boot.enable = true;
    boot.loader.efi.canTouchEfiVariables = true;

    networking.hostName = "ethang-lp"; # Define your hostname.
    networking.networkmanager.enable = true;  # Easiest to use and most distros use this by default.

    # Set your time zone.
    time.timeZone = "America/Halifax";

    # For natural touchpad scrolling
    services.libinput.enable = true;
    services.libinput.touchpad.naturalScrolling = true;

    # NOTE(Ethan): Since we are using unstable, pin dbus
    services.dbus.implementation = "dbus";

    # Enable the X11 windowing system.
    # services.xserver.enable = true;

    # Configure keymap in X11
    # services.xserver.xkb.layout = "us";
    # services.xserver.xkb.options = "eurosign:e,caps:escape";

    # Enable CUPS to print documents.
    services.printing.enable = true;

    services.pipewire = {
        enable = true;
        pulse.enable = true;
    };

    hardware.bluetooth.enable = true;

    programs.hyprland = {
        enable = true;
        xwayland.enable = true;
    };

    # Define a user account. Don't forget to set a password with ‘passwd’.
    users.users.ethang = {
        isNormalUser = true;
        extraGroups = [ "wheel" ];
        packages = with pkgs; [
            tree
        ];
    };

    # Set zsh as the default system shell
    programs.zsh.enable = true;
    users.defaultUserShell = pkgs.zsh;

    # List packages installed in system profile.
    # You can use https://search.nixos.org/ to find more packages (and options).
    environment.systemPackages = with pkgs; [
        # Base system packages
        vim 
        unzip
        git
        wget
        brightnessctl

        # Desktop specific stuff
        hyprlock
        hyprlauncher
        hyprpaper
        hyprlandPlugins.hy3
        waybar
        alacritty
        bluetui

        # For the screenshot trick (thanks Justen)
        grim
        slurp
        swappy
    ];

    nix.settings.experimental-features = ["nix-command" "flakes"];

    # Some programs need SUID wrappers, can be configured further or are
    # started in user sessions.
    # programs.mtr.enable = true;
    # programs.gnupg.agent = {
    #   enable = true;
    #   enableSSHSupport = true;
    # };

    # Enable the OpenSSH daemon.
    services.openssh = {
        enable = true;
        # Open traffic on port 22
        openFirewall = true;
        settings = {
            # Security recommendations:
            PermitRootLogin = "no";
            PasswordAuthentication = false;
        };
    };

    # Open ports in the firewall.
    # networking.firewall.allowedTCPPorts = [ ... ];
    # networking.firewall.allowedUDPPorts = [ ... ];
    # Or disable the firewall altogether.
    # networking.firewall.enable = false;

    # Copy the NixOS configuration file and link it from the resulting system
    # (/run/current-system/configuration.nix). This is useful in case you
    # accidentally delete configuration.nix.
    # system.copySystemConfiguration = true;

    # NOTE(Ethan): No need to change ever
    system.stateVersion = "25.05";
}

