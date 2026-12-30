{ pkgs, llm-agents, ... }:

# Linux host extras.
#
# Imported only by Linux hosts. CLI tools, GUI apps, hardware
# introspection, password utilities, clipboard glue.

let
  handyPkg = llm-agents.packages.${pkgs.stdenv.hostPlatform.system}.handy;

  handyWrapped = pkgs.symlinkJoin {
    name = "handy";
    paths = [ handyPkg ];
    nativeBuildInputs = [ pkgs.makeWrapper ];
    postBuild = ''
      rm -rf $out/bin
      mkdir -p $out/bin
      makeWrapper ${handyPkg}/bin/handy $out/bin/handy \
        --set WEBKIT_DISABLE_DMABUF_RENDERER 1
    '';
  };
in

{
  home.packages = with pkgs; [
    citrix-workspace
    google-chrome
    gparted
    heroic
    keepassxc
    libreoffice
    handyWrapped
    llm-agents.packages.${pkgs.stdenv.hostPlatform.system}.antigravity-cli
    llm-agents.packages.${pkgs.stdenv.hostPlatform.system}.antigravity-hub
    llm-agents.packages.${pkgs.stdenv.hostPlatform.system}.claude-code
    llm-agents.packages.${pkgs.stdenv.hostPlatform.system}.opencode2
    llm-agents.packages.${pkgs.stdenv.hostPlatform.system}.pi
    localsend
    lshw
    mkpasswd
    ntfs3g
    slack
    teams-for-linux
    xsel
    vscode
  ];
}
