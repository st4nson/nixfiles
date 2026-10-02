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
    llm-agents.packages.${pkgs.system}.claude-code
    llm-agents.packages.${pkgs.system}.handy
    llm-agents.packages.${pkgs.system}.opencode
    llm-agents.packages.${pkgs.system}.pi
    localsend
    lshw
    mkpasswd
    ntfs3g
    slack
    teams-for-linux
    xsel
  ];
}
