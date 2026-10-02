{ pkgs, llm-agents, ... }:

# Linux host extras.
#
# Imported only by Linux hosts. CLI tools, GUI apps, hardware
# introspection, password utilities, clipboard glue.

{
  home.packages = with pkgs; [
    citrix_workspace
    google-chrome
    gparted
    heroic
    keepassxc
    libreoffice
    llm-agents.packages.${pkgs.stdenv.hostPlatform.system}.claude-code
    llm-agents.packages.${pkgs.stdenv.hostPlatform.system}.handy
    llm-agents.packages.${pkgs.stdenv.hostPlatform.system}.opencode
    llm-agents.packages.${pkgs.stdenv.hostPlatform.system}.pi
    localsend
    lshw
    mkpasswd
    ntfs3g
    slack
    teams-for-linux
    xsel
  ];
}
