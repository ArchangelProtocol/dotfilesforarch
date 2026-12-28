# zsh setup for the Catppuccin rice: one quiet line
# Add aliases or settings here that should only exist in this rice.
zstyle ':vcs_info:*' formats ' %F{#@@violet@@} %b%f'
PS1='%B%F{#@@sky@@}%2~%f%b${vcs_info_msg_0_} %(?.%F{#@@green@@}.%F{#@@pink@@})❯%f '
RPROMPT=''
