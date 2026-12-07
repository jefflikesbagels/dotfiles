if [ -n "$TMUX" ] && [ -r "$HOME/.profile" ]; then
    # called inside tmux session, do tmux things
    . ~/.profile

fi
# Trigger ~/.bashrc commands
. ~/.bashrc
