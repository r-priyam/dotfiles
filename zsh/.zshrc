HISTFILE=~/.zsh_history
HISTSIZE=100000
SAVEHIST=100000
setopt share_history extended_history hist_ignore_all_dups hist_ignore_space hist_reduce_blanks

setopt extended_glob auto_cd auto_pushd pushd_ignore_dups interactive_comments
bindkey -e
bindkey '^[[1;3D' backward-word # option+left
bindkey '^[[1;3C' forward-word  # option+right

# Completion. The full check runs once a day; other shells use the cache.
fpath=(/opt/homebrew/share/zsh/site-functions $fpath)
autoload -Uz compinit
if [[ -n ~/.zcompdump(#qN.mh-24) ]]; then compinit -C; else compinit && touch ~/.zcompdump; fi
zstyle ':completion:*' menu select
zstyle ':completion:*' matcher-list 'm:{a-z}={A-Z}'

export EDITOR=nvim
export KUBE_EDITOR='code --wait'
export PROMPT_EOL_MARK=''
export FZF_DEFAULT_OPTS='--color=dark,fg:-1,bg:-1,hl:#c678dd,fg+:#ffffff,bg+:#4b5263,hl+:#d858fe,info:#98c379,prompt:#61afef,pointer:#be5046,marker:#e5c07b,spinner:#61afef,header:#61afef,gutter:-1'

# Tools. mise goes first, since it can provide the others.
(($+commands[mise])) && eval "$(mise activate zsh)"
(($+commands[fzf])) && source <(fzf --zsh)
(($+commands[zoxide])) && eval "$(zoxide init zsh --cmd cd)"
(($+commands[starship])) && eval "$(starship init zsh)"

for file in ~/.config/zsh/{aliases,functions}.zsh ~/.zshrc.local; do
  [[ -r $file ]] && source $file
done
unset file

# Plugins. Syntax highlighting has to load last.
for plugin in zsh-autosuggestions zsh-syntax-highlighting; do
  [[ -r /opt/homebrew/share/$plugin/$plugin.zsh ]] && source /opt/homebrew/share/$plugin/$plugin.zsh
done
unset plugin
