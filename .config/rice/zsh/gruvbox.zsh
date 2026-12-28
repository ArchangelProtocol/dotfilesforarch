# zsh setup for the Gruvbox rice: round pills
# Add aliases or settings here that should only exist in this rice.
zstyle ':vcs_info:*' formats ' %F{#@@green@@}%K{#@@green@@}%F{#@@bg@@} %b%k%F{#@@green@@}%f'
PS1='%F{#@@yellow@@}%K{#@@yellow@@}%F{#@@bg@@}%B%n%b%k%F{#@@yellow@@}%f %F{#@@panel2@@}%K{#@@panel2@@}%F{#@@fg@@}%~%k%F{#@@panel2@@}%f${vcs_info_msg_0_}
%(?.%F{#@@green@@}.%F{#@@pink@@})❯%f '
RPROMPT='%(?..%F{#@@pink@@}%K{#@@pink@@}%F{#@@bg@@}%?%k%F{#@@pink@@}%f)'
