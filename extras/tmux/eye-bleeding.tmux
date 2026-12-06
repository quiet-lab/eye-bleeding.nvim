#!/usr/bin/env bash

# eye-bleeding colors for Tmux

set -g mode-style "fg=#007eb8,bg=#272727"

set -g message-style "fg=#007eb8,bg=#272727"
set -g message-command-style "fg=#007eb8,bg=#272727"

set -g pane-border-style "fg=#272727"
set -g pane-active-border-style "fg=#007eb8"

set -g status "on"
set -g status-justify "left"

set -g status-style "fg=#007eb8,bg=#0c0c0c"

set -g status-left-length "100"
set -g status-right-length "100"

set -g status-left-style NONE
set -g status-right-style NONE

set -g status-left "#[fg=#000000,bg=#007eb8,bold] #S #[fg=#007eb8,bg=#0c0c0c,nobold,nounderscore,noitalics]"
set -g status-right "#[fg=#0c0c0c,bg=#0c0c0c,nobold,nounderscore,noitalics]#[fg=#007eb8,bg=#0c0c0c] #{prefix_highlight} #[fg=#272727,bg=#0c0c0c,nobold,nounderscore,noitalics]#[fg=#007eb8,bg=#272727] %Y-%m-%d  %I:%M %p #[fg=#007eb8,bg=#272727,nobold,nounderscore,noitalics]#[fg=#000000,bg=#007eb8,bold] #h "
if-shell '[ "$(tmux show-option -gqv "clock-mode-style")" == "24" ]' {
  set -g status-right "#[fg=#0c0c0c,bg=#0c0c0c,nobold,nounderscore,noitalics]#[fg=#007eb8,bg=#0c0c0c] #{prefix_highlight} #[fg=#272727,bg=#0c0c0c,nobold,nounderscore,noitalics]#[fg=#007eb8,bg=#272727] %Y-%m-%d  %H:%M #[fg=#007eb8,bg=#272727,nobold,nounderscore,noitalics]#[fg=#000000,bg=#007eb8,bold] #h "
}

setw -g window-status-activity-style "underscore,fg=#777777,bg=#0c0c0c"
setw -g window-status-separator ""
setw -g window-status-style "NONE,fg=#777777,bg=#0c0c0c"
setw -g window-status-format "#[fg=#0c0c0c,bg=#0c0c0c,nobold,nounderscore,noitalics]#[default] #I  #W #F #[fg=#0c0c0c,bg=#0c0c0c,nobold,nounderscore,noitalics]"
setw -g window-status-current-format "#[fg=#0c0c0c,bg=#272727,nobold,nounderscore,noitalics]#[fg=#007eb8,bg=#272727,bold] #I  #W #F #[fg=#272727,bg=#0c0c0c,nobold,nounderscore,noitalics]"

# tmux-plugins/tmux-prefix-highlight support
set -g @prefix_highlight_output_prefix "#[fg=#a38a11]#[bg=#0c0c0c]#[fg=#0c0c0c]#[bg=#a38a11]"
set -g @prefix_highlight_output_suffix ""
