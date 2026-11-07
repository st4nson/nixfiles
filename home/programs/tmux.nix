{ pkgs, ... }:

{
  programs.tmux = {
    enable = true;
    package = pkgs.tmux;

    terminal = "xterm-256color";
    keyMode = "vi";
    baseIndex = 0;
    escapeTime = 0;
    historyLimit = 50000;
    clock24 = true;

    aggressiveResize = true;
    secureSocket = false;
    customPaneNavigationAndResize = true;

    extraConfig = ''
      set -g default-terminal "$TERM"
      set-option -ga terminal-overrides ",$TERM:Tc"
      set -g mouse on           # mouse support

      # Window name precedence: an app's OSC title (e.g. OpenCode session) wins
      # over tmux's default running-command name, which is used until an app
      # sets a title (pane_title starts as the hostname). An explicit
      # `prefix ,` rename still overrides both per-window.
      set -g automatic-rename-format "#{?#{==:#{pane_title},#{host}},#{?pane_in_mode,[tmux],#{pane_current_command}},#{pane_title}}"

      # stop confusion while spliting windows
      bind | split-window -h
      bind - split-window -v
      unbind %
      unbind '"'

      # hot-reload config file
      bind r source-file ~/.tmux.conf

      # Sync panes
      bind e setw synchronize-panes on
      bind E setw synchronize-panes off

      # Colors
      set -g pane-active-border-style bg=default,fg=#5cafb0
      set -g pane-border-style fg=#5cafb0

      # Set inactive/active window style
      set -g window-style 'bg=#1e1e2e'
      set -g window-active-style 'fg=#cad3f5,bg=#24273a'

      # FIX: https://github.com/tmux/tmux/issues/4162#issuecomment-2412933177
      set -gu default-command
      set -g default-shell "$SHELL"
    '';

    plugins = with pkgs; [
      tmuxPlugins.copycat
      {
        plugin = tmuxPlugins.catppuccin;
        extraConfig = ''
          set -g @catppuccin_flavour 'macchiato' # or frappe, macchiato, mocha
          # Show the window name, not the pane title (catppuccin defaults to #T,
          # which apps hijack via OSC title sequences), so manual renames stick.
          set -g @catppuccin_window_text " #W"
          set -g @catppuccin_window_current_text " #W"
        '';
      }
      tmuxPlugins.prefix-highlight
      tmuxPlugins.resurrect
      tmuxPlugins.continuum
      tmuxPlugins.yank
    ];

    tmuxinator.enable = true;
  };
}
