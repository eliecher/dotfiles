##### TERMINAL + COLORS #####

set -g default-terminal "tmux-256color"
# set -g default-terminal "screen-256color"
# set -ag terminal-overrides ",alacritty:RGB"
set -as terminal-overrides ',xterm-256color:RGB'
set -ga terminal-features 'xterm-256color:RGB'

##### HISTORY + MOUSE #####
set-option -g history-limit 50000
set -g mouse off
set -g renumber-windows on
set -g base-index 1
setw -g pane-base-index 1
set-option -g allow-rename off

##### VIM COPY MODE #####
setw -g mode-keys vi

##### VIM AWARE SPLIT NAVIGATION #####

is_vim="ps -o state= -o comm= -t '#{pane_tty}' \
    | grep -iqE '^[^TXZ ]+ +(\\S+\\/)?g?(view|n?vim?x?)(diff)?$'"

bind -n C-h if-shell "$is_vim" 'send-keys C-h' 'select-pane -L'
bind -n C-j if-shell "$is_vim" 'send-keys C-j' 'select-pane -D'
bind -n C-k if-shell "$is_vim" 'send-keys C-k' 'select-pane -U'
bind -n C-l if-shell "$is_vim" 'send-keys C-l' 'select-pane -R'

##### SPLITS + RESIZE #####
bind -n C-\\ split-window -v
bind -n C-q split-window -h
bind q kill-pane

# Resize like Vim
bind -r H resize-pane -L 6
bind -r J resize-pane -D 6
bind -r K resize-pane -U 6
bind -r L resize-pane -R 6

##### COLORS + STATUS BAR #####
# Colors
set -g status-bg "#1e1e1e"
set -g status-fg white
set -g status-interval 5

# Session name in bold orange
set -g status-left "#[fg=colour208,bold]#S #[default]"

# Right side: date + 12-hour time
set -g status-right "#[fg=blue,bold]%Y-%m-%d #[fg=white]| #[fg=blue,bold]%I:%M %p "

# Active/inactive window titles
setw -g window-status-format "#[fg=white]#I:#W"
setw -g window-status-current-format "#[fg=blue,bold]#I:#W"

##### PLUGINS (TPM) #####
set -g @plugin 'tmux-plugins/tpm'
set -g @plugin 'tmux-plugins/tmux-resurrect'
set -g @plugin 'tmux-plugins/tmux-yank'
set -g @plugin 'tmux-plugins/tmux-copycat'


# Initialize TPM (keep at bottom)
run '~/.tmux/plugins/tpm/tpm'
