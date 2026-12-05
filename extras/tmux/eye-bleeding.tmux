#!/usr/bin/env bash

# eye-bleeding colors for Tmux

set -g mode-style "fg=#009de6,bg=#3d3d3d"

set -g message-style "fg=#009de6,bg=#3d3d3d"
set -g message-command-style "fg=#009de6,bg=#3d3d3d"

set -g pane-border-style "fg=#3d3d3d"
set -g pane-active-border-style "fg=#009de6"

set -g status "on"
set -g status-justify "left"

set -g status-style "fg=#009de6,bg=#0c0c0c"

set -g status-left-length "100"
set -g status-right-length "100"

set -g status-left-style NONE
set -g status-right-style NONE

set -g status-left "#[fg=#000000,bg=#009de6,bold] #S #[fg=#009de6,bg=#0c0c0c,nobold,nounderscore,noitalics]"
set -g status-right "#[fg=#0c0c0c,bg=#0c0c0c,nobold,nounderscore,noitalics]#[fg=#009de6,bg=#0c0c0c] #{prefix_highlight} #[fg=#3d3d3d,bg=#0c0c0c,nobold,nounderscore,noitalics]#[fg=#009de6,bg=#3d3d3d] %Y-%m-%d  %I:%M %p #[fg=#009de6,bg=#3d3d3d,nobold,nounderscore,noitalics]#[fg=#000000,bg=#009de6,bold] #h "
if-shell '[ "$(tmux show-option -gqv "clock-mode-style")" == "24" ]' {
  set -g status-right "#[fg=#0c0c0c,bg=#0c0c0c,nobold,nounderscore,noitalics]#[fg=#009de6,bg=#0c0c0c] #{prefix_highlight} #[fg=#3d3d3d,bg=#0c0c0c,nobold,nounderscore,noitalics]#[fg=#009de6,bg=#3d3d3d] %Y-%m-%d  %H:%M #[fg=#009de6,bg=#3d3d3d,nobold,nounderscore,noitalics]#[fg=#000000,bg=#009de6,bold] #h "
}

setw -g window-status-activity-style "underscore,fg=#959595,bg=#0c0c0c"
setw -g window-status-separator ""
setw -g window-status-style "NONE,fg=#959595,bg=#0c0c0c"
setw -g window-status-format "#[fg=#0c0c0c,bg=#0c0c0c,nobold,nounderscore,noitalics]#[default] #I  #W #F #[fg=#0c0c0c,bg=#0c0c0c,nobold,nounderscore,noitalics]"
setw -g window-status-current-format "#[fg=#0c0c0c,bg=#3d3d3d,nobold,nounderscore,noitalics]#[fg=#009de6,bg=#3d3d3d,bold] #I  #W #F #[fg=#3d3d3d,bg=#0c0c0c,nobold,nounderscore,noitalics]"

# tmux-plugins/tmux-prefix-highlight support
set -g @prefix_highlight_output_prefix "#[fg=#ccad15]#[bg=#0c0c0c]#[fg=#0c0c0c]#[bg=#ccad15]"
set -g @prefix_highlight_output_suffix ""
