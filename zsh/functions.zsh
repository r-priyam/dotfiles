sso() { aws sso login --profile "$1"; }

# Prune remotes, then delete every local branch except main and the current one.
# Unmerged branches go too.
clear-branches() { git fetch --all --prune && git br-delete-useless-force; }
