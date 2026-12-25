{
  config,
  lib,
  pkgs,
  ...
}:

# Shared graphical applications and options. Session-specific modules import this file.
{
  options.vars.wallpaper = lib.mkOption {
    type = lib.types.path;
    example = ../../pics/2077.png;
    description = "Image linked at ~/.config/wallpapers/bg.png for the graphical session.";
  };

  config = {
    home.packages = with pkgs; [
      # Required by the system-wide fcitx5 input methods.
      noto-fonts
      noto-fonts-cjk-sans
      noto-fonts-color-emoji

      pavucontrol
      mpv
      keepassxc
      brave
      librewolf
    ];

    fonts.fontconfig.enable = true;

    xdg.configFile."wallpapers/bg.png".source = config.vars.wallpaper;
  };
}
