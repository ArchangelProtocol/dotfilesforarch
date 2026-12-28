# zsh setup for the Nord rice: thin connected lines
# Add aliases or settings here that should only exist in this rice.
zstyle ':vcs_info:*' formats '%F{#@@dim2@@}─(%F{#@@violet@@} %b%F{#@@dim2@@})%f'
PS1='%F{#@@dim2@@}╭─[%F{#@@cyan@@}%n%F{#@@dim2@@}]─[%F{#@@fg@@}%~%F{#@@dim2@@}]%f${vcs_info_msg_0_}
%F{#@@dim2@@}╰─%(?.%F{#@@cyan@@}.%F{#@@pink@@})>%f '
RPROMPT='%(?..%F{#@@pink@@}exit %?  %f)%F{#@@dim2@@}%T%f'
