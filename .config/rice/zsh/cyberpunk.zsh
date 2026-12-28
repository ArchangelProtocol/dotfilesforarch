# zsh setup for the Cyberpunk rice: sharp blocks, clock on the right
# Add aliases or settings here that should only exist in this rice.
zstyle ':vcs_info:*' formats ' %F{#@@yellow@@} %b%f'
PS1='%K{#@@pink@@}%F{#@@bg@@}%B %n %b%k%K{#@@panel2@@}%F{#@@pink@@}%F{#@@cyan@@} %~ %k%F{#@@panel2@@}%f${vcs_info_msg_0_}
%(?.%F{#@@green@@}.%F{#@@pink@@})>>%f '
RPROMPT='%(?..%F{#@@pink@@}ERR %?%f )%F{#@@dim@@}%*%f'
