if [[ -r "${XDG_CACHE_HOME:-$HOME/.cache}/p10k-instant-prompt-${(%):-%n}.zsh" ]]; then
  source "${XDG_CACHE_HOME:-$HOME/.cache}/p10k-instant-prompt-${(%):-%n}.zsh"
fi

export ZSH="${ZSH:-$HOME/.oh-my-zsh}"
typeset -U path fpath
path=("$HOME/.local/bin" $path)
[[ -d "${ZDOTDIR:-$HOME}/.zsh_functions" ]] && fpath+=("${ZDOTDIR:-$HOME}/.zsh_functions")

if [[ -r "$ZSH/oh-my-zsh.sh" ]]; then
  ZSH_THEME=robbyrussell
  if [[ -r "${ZSH_CUSTOM:-$ZSH/custom}/themes/powerlevel10k/powerlevel10k.zsh-theme" ]]; then
    ZSH_THEME=powerlevel10k/powerlevel10k
  fi
  plugins=(git)
  source "$ZSH/oh-my-zsh.sh"
  [[ $ZSH_THEME == powerlevel10k/powerlevel10k && -r ~/.p10k.zsh ]] && source ~/.p10k.zsh
fi

if (( $+commands[lsd] )); then
  alias ls=lsd
  alias lt='lsd --tree'
fi
alias l='ls -l'
alias la='ls -a'
alias lla='ls -la'
if (( ! $+commands[fd] && $+commands[fdfind] )); then
  alias fd=fdfind
fi
export TERMINAL=kitty

export NVM_DIR="${NVM_DIR:-$HOME/.nvm}"
[[ -s "$NVM_DIR/nvm.sh" ]] && source "$NVM_DIR/nvm.sh"
export SDKMAN_DIR="${SDKMAN_DIR:-$HOME/.sdkman}"
[[ -s "$SDKMAN_DIR/bin/sdkman-init.sh" ]] && source "$SDKMAN_DIR/bin/sdkman-init.sh"
[[ -s "$HOME/.gvm/scripts/gvm" ]] && source "$HOME/.gvm/scripts/gvm"

# Keep host-specific setup such as conda initialization and proxies local.
if [[ -r "${ZDOTDIR:-$HOME}/.zshrc.local" ]]; then
  source "${ZDOTDIR:-$HOME}/.zshrc.local"
fi
