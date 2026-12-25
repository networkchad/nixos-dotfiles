{ pkgs, ... }:

# Shared graphical system profile. Session-specific modules import it; hosts override
# the US keyboard default only when needed.
{
  services.displayManager.ly = {
    enable = true;

    settings = {
      # Do not persist username/session in cleartext /etc/ly/save.txt.
      save = false;

      # The session entry is not a shell. Use tty2 for rescue.
      shell = false;
    };
  };

  # Keep man pages, but omit HTML/info/NixOS documentation from the desktop closure.
  documentation = {
    doc.enable = false;
    info.enable = false;
    nixos.enable = false;
  };

  i18n.inputMethod = {
    enable = true;
    type = "fcitx5";
    fcitx5.addons = with pkgs; [
      fcitx5-mozc
      fcitx5-chewing
    ];
  };

  security.rtkit.enable = true;
  services.pipewire.alsa.support32Bit = true; # Steam/Wine/old games

  services.speechd.enable = false;

  # Suspend on lid close on battery or external power, but keep docked laptops running.
  # The session's xss-lock setup locks before sleep; logind does not handle locking.
  services.logind.settings.Login = {
    HandleLidSwitch = "suspend";
    HandleLidSwitchExternalPower = "suspend";
    HandleLidSwitchDocked = "ignore";
  };
}
