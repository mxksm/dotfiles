# Powerlevel10k instant prompt. Anything that asks for input must go above this.
if [[ -r "${XDG_CACHE_HOME:-$HOME/.cache}/p10k-instant-prompt-${(%):-%n}.zsh" ]]; then
  source "${XDG_CACHE_HOME:-$HOME/.cache}/p10k-instant-prompt-${(%):-%n}.zsh"
fi

# Paths and tools. Keep PATH unique when reloading this file with `up`.
export CONFIG_DIR="${XDG_CONFIG_HOME:-$HOME/.config}"
export ZSH="${ZSH:-$HOME/.oh-my-zsh}"
_brew_prefix="${HOMEBREW_PREFIX:-/opt/homebrew}"
[[ -d "$_brew_prefix" ]] || _brew_prefix=/usr/local

# Prefer the existing scripts checkout; also support one inside .config.
_scripts_dir="${SCRIPTS_DIR:-$HOME/scripts}"
if [[ ! -d "$_scripts_dir" && -d "$CONFIG_DIR/scripts" ]]; then
  _scripts_dir="$CONFIG_DIR/scripts"
fi

typeset -U path PATH
path=(
  "$HOME/.cargo/bin"
  "$_brew_prefix/opt/tcl-tk/bin"
  "$HOME/.local/bin"
  "$_brew_prefix/opt/python@3.12/libexec/bin"
  "$_scripts_dir"
  $path
  "$HOME/go/bin"
)
export PATH

if [[ -d "$_brew_prefix/opt/tcl-tk" ]]; then
  export LDFLAGS="-L$_brew_prefix/opt/tcl-tk/lib"
  export CPPFLAGS="-I$_brew_prefix/opt/tcl-tk/include"
fi
if (( $+commands[pdflatex] )); then
  export IPEPDFFLATEX="${commands[pdflatex]}"
fi

# Oh My Zsh supplies completions and plugins; Powerlevel10k supplies the prompt.
ZSH_THEME=""
plugins=(git web-search)
zstyle ':omz:update' mode reminder
zstyle ':omz:*' aliases no
[[ ! -r "$ZSH/oh-my-zsh.sh" ]] || source "$ZSH/oh-my-zsh.sh"

# Personal commands.
if [[ -r "$_scripts_dir/pdf.zsh" ]]; then
  # Remove the wrapper alias before redefining pdf() on a reload.
  (( ! $+aliases[pdf] )) || unalias pdf
  source "$_scripts_dir/pdf.zsh"
fi
alias winit='work init'
alias wopen='work open'
alias py='python3'
alias ip='ipconfig getifaddr en0'
alias ipe='/Applications/Ipe.app/Contents/MacOS/ipe'
alias gitall='git add . && git commit -m "update"'
alias ...='cd ../..'
alias ....='cd ../../..'
alias up='source "${ZDOTDIR:-$HOME}/.zshrc"'

# The trailing spaces also allow alias expansion in the helpers' arguments.
alias pdf='pdf '
alias clr='clr '
if (( $+commands[eza] )); then
  alias l='eza --icons -I "Movies|Music|Pictures|Public|Library|Desktop"'
  alias ls='l'
fi

tda() {
  work open "$HOME/Documents/university/tda/2_year/"
}

# Use the installed terminal-tools shell on each cluster.
gilbreth() {
  ssh -t gilbreth \
    'exec env -u FPATH -u FPATHDIR "$HOME/.local/share/terminal-tools/bin/zsh" -i'
}

topgraph() {
  ssh -t mlavrenk@topgraph.cs.purdue.edu \
    'exec env -u FPATH -u FPATHDIR "$HOME/.local/share/terminal-tools/bin/zsh" -i'
}

gautschi() {
  ssh -t gautschi \
    'exec env -u FPATH -u FPATHDIR "$HOME/.local/share/terminal-tools/bin/zsh" -i'
}

# Editing and directory navigation.
bindkey -v
bindkey '^R' history-incremental-search-backward
bindkey '^S' history-incremental-search-forward
(( ! $+commands[zoxide] )) || eval "$(zoxide init --cmd c zsh)"
ZSH_AUTOSUGGEST_HIGHLIGHT_STYLE='fg=#add8e6'

# Load one installed copy of each optional extension.
_source_first() {
  local file
  for file in "$@"; do
    if [[ -r "$file" ]]; then
      source "$file"
      return
    fi
  done
  return 0
}

_source_first \
  "${ZSH_CUSTOM:-$ZSH/custom}/plugins/zsh-autosuggestions/zsh-autosuggestions.zsh" \
  "$CONFIG_DIR/zsh/plugins/zsh-autosuggestions/zsh-autosuggestions.zsh" \
  "$_brew_prefix/share/zsh-autosuggestions/zsh-autosuggestions.zsh"

_source_first \
  "$_brew_prefix/share/powerlevel10k/powerlevel10k.zsh-theme" \
  "${ZSH_CUSTOM:-$ZSH/custom}/themes/powerlevel10k/powerlevel10k.zsh-theme"
[[ ! -r "$HOME/.p10k.zsh" ]] || source "$HOME/.p10k.zsh"

# Syntax highlighting must load after plugins and keybindings.
_source_first \
  "${ZSH_CUSTOM:-$ZSH/custom}/plugins/zsh-syntax-highlighting/zsh-syntax-highlighting.zsh" \
  "$CONFIG_DIR/zsh/plugins/zsh-syntax-highlighting/zsh-syntax-highlighting.zsh" \
  "$_brew_prefix/share/zsh-syntax-highlighting/zsh-syntax-highlighting.zsh"

unfunction _source_first
unset _brew_prefix _scripts_dir
