{
  config,
  pkgs,
  lib,
  options,
  ...
}:

{
  # Nheko
  nixpkgs.config.permittedInsecurePackages = [ "olm-3.2.16" ];

  programs.bash = {
    enable = true;
    completion.enable = true;
  };

  users.extraUsers.epoch = {
    description = "Adolph";
    isNormalUser = true;
    uid = 1000;
    extraGroups = [
      "audio"
      "dialout"
      "networkmanager"
      "plugdev"
      "wheel"
    ];
    shell = pkgs.bash;
    packages = with pkgs; [
      brave
      btop
      exiftool
      fzf
      gopass
      isync
      librewolf
      libsecret
      msmtp
      mumble
      neomutt
      neovim
      nextcloud-client
      nheko
      obsidian
      pavucontrol
      senpai
      telegram-desktop
      unzip
      vlc
      winbox4
      zip
    ];
  };

  environment.sessionVariables = {
    "GDK_DISABLE" = "gles-api";
  };

  xdg.mime.defaultApplications = {
    "text/html" = "brave-browser.desktop";
    "x-scheme-handler/http" = "brave-browser.desktop";
    "x-scheme-handler/https" = "brave-browser.desktop";
    "x-scheme-handler/about" = "brave-browser.desktop";
    "x-scheme-handler/unknown" = "brave-browser.desktop";
  };

  environment.sessionVariables.BROWSER = "brave";

  environment.etc."xdg/xfce4/helpers.rc".text = ''
    WebBrowser=brave
  '';
}
