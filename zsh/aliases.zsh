if (($+commands[eza])); then
  alias ls='eza --grid --all --icons --sort=type'
  alias ll='eza --long --all --icons --sort=type'
  alias l='ll'
fi
(($+commands[bat])) && alias cat='bat --theme="Visual Studio Dark+"'
(($+commands[nvim])) && alias vim='nvim'
alias md='mkdir -p'
alias rd='rmdir'

# Git (more in git/config)
alias branch='git checkout'
alias pull='git pull'

if (($+commands[kubectl])); then
  alias k='kubectl'
  alias kgp='kubectl get pods'
  alias kdp='kubectl describe pods'
  alias kgd='kubectl get deployment'
  alias kgs='kubectl get svc'
  alias kgi='kubectl get ingress'
  alias kgj='kubectl get job'
fi

alias venv='source .venv/bin/activate'
