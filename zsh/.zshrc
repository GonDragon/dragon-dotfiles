# Historial
HISTFILE=~/.zsh_history
HISTSIZE=50000
SAVEHIST=50000
setopt HIST_IGNORE_DUPS HIST_IGNORE_SPACE SHARE_HISTORY

# Teclas
bindkey -e
bindkey '^[[H'  beginning-of-line   # Home
bindkey '^[[F'  end-of-line         # End
bindkey '^[[3~' delete-char         # Supr

# Autocompletado con Tab (solo cuando lo pedís)
autoload -Uz compinit && compinit

# Sugerencias basadas únicamente en el historial
source /usr/share/zsh/plugins/zsh-autosuggestions/zsh-autosuggestions.zsh
ZSH_AUTOSUGGEST_STRATEGY=(history)
bindkey '^ ' autosuggest-accept     # Ctrl+Espacio
bindkey '^[[A' history-beginning-search-backward # Ctrl+Up

# Prompt simple
PROMPT='%F{cyan}%~%f %# '

# Comandos
fastfetch

export PATH="$HOME/.local/bin:$PATH"
eval "$(starship init zsh)"
