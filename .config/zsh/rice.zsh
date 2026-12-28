# zsh setup for the Cyberpunk rice: sharp blocks, clock on the right
# Add aliases or settings here that should only exist in this rice.
zstyle ':vcs_info:*' formats ' %F{#fffc58} %b%f'
PS1='%K{#ff0055}%F{#0b0714}%B %n %b%k%K{#2a1848}%F{#ff0055}%F{#00e5ff} %~ %k%F{#2a1848}%f${vcs_info_msg_0_}
%(?.%F{#00ff9c}.%F{#ff0055})>>%f '
RPROMPT='%(?..%F{#ff0055}ERR %?%f )%F{#9d8fc0}%*%f'
