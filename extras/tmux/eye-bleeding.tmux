#!/usr/bin/env bash

# eye-bleeding colors for Tmux

set -g mode-style "fg=#00aeff,bg=#444444"

set -g message-style "fg=#00aeff,bg=#444444"
set -g message-command-style "fg=#00aeff,bg=#444444"

set -g pane-border-style "fg=#444444"
set -g pane-active-border-style "fg=#00aeff"

set -g status "on"
set -g status-justify "left"

set -g status-style "fg=#00aeff,bg=#0c0c0c"

set -g status-left-length "100"
set -g status-right-length "100"

set -g status-left-style NONE
set -g status-right-style NONE

set -g status-left "#[fg=#000000,bg=#00aeff,bold] #S #[fg=#00aeff,bg=#0c0c0c,nobold,nounderscore,noitalics]"
set -g status-right "#[fg=#0c0c0c,bg=#0c0c0c,nobold,nounderscore,noitalics]#[fg=#00aeff,bg=#0c0c0c] #{prefix_highlight} #[fg=#444444,bg=#0c0c0c,nobold,nounderscore,noitalics]#[fg=#00aeff,bg=#444444] %Y-%m-%d  %I:%M %p #[fg=#00aeff,bg=#444444,nobold,nounderscore,noitalics]#[fg=#000000,bg=#00aeff,bold] #h "
if-shell '[ "$(tmux show-option -gqv "clock-mode-style")" == "24" ]' {
  set -g status-right "#[fg=#0c0c0c,bg=#0c0c0c,nobold,nounderscore,noitalics]#[fg=#00aeff,bg=#0c0c0c] #{prefix_highlight} #[fg=#444444,bg=#0c0c0c,nobold,nounderscore,noitalics]#[fg=#00aeff,bg=#444444] %Y-%m-%d  %H:%M #[fg=#00aeff,bg=#444444,nobold,nounderscore,noitalics]#[fg=#000000,bg=#00aeff,bold] #h "
}

setw -g window-status-activity-style "underscore,fg=#959595,bg=#0c0c0c"
setw -g window-status-separator ""
setw -g window-status-style "NONE,fg=#959595,bg=#0c0c0c"
setw -g window-status-format "#[fg=#0c0c0c,bg=#0c0c0c,nobold,nounderscore,noitalics]#[default] #I  #W #F #[fg=#0c0c0c,bg=#0c0c0c,nobold,nounderscore,noitalics]"
setw -g window-status-current-format "#[fg=#0c0c0c,bg=#444444,nobold,nounderscore,noitalics]#[fg=#00aeff,bg=#444444,bold] #I  #W #F #[fg=#444444,bg=#0c0c0c,nobold,nounderscore,noitalics]"

# tmux-plugins/tmux-prefix-highlight support
set -g @prefix_highlight_output_prefix "#[fg=#e3c017]#[bg=#0c0c0c]#[fg=#0c0c0c]#[bg=#e3c017]"
set -g @prefix_highlight_output_suffix ""
