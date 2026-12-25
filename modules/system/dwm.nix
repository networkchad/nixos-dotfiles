{ ... }:

# X11 + dwm session profile, layered over the shared graphical settings.
{
  imports = [ ./desktop.nix ];

  nixpkgs.overlays = [ (import ../../pkgs) ];

  services.xserver = {
    enable = true;
    autoRepeatDelay = 200;
    autoRepeatInterval = 35;

    # NVIDIA PRIME BusIDs are written only to xorg.conf; disabling this breaks offload.
    exportConfiguration = true;

    # Supplies the ly session entry and dwm binary; ~/.xsession controls startup.
    windowManager.dwm.enable = true;
  };

  services.displayManager.defaultSession = "none+dwm";

  programs.slock.enable = true;

  services.picom = {
    enable = true;

    # st alpha needs a compositor. GLX/vsync runs on the Intel session GPU under PRIME;
    # unredir-if-possible lets fullscreen applications bypass picom's swap chain.
    backend = "glx";
    vSync = true;
    settings.unredir-if-possible = true;
  };
}
