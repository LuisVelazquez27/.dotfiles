# =============================================================================
# .zshrc - Estación de Desarrollo de Alto Rendimiento (macOS)
# =============================================================================

# --- 1. ENTORNO BASE Y PATH ---
export PATH="/opt/homebrew/bin:$PATH"
# MySQL Client
export PATH="/opt/homebrew/opt/mysql-client/bin:$PATH"
# Binarios locales
export PATH="$HOME/.local/bin:$PATH"

# --- 2. PERFIL DE INGENIERÍA DE SOFTWARE ---
export SEMESTRE="$HOME/01_University/Semestre_Actual"
export CODE="$HOME/02_Code/Active"
export STACK="$HOME/03_Stack"
export NOTAS="$HOME/04_Notes"

alias uni="cd $SEMESTRE"
alias code="cd $CODE"
alias stack="cd $STACK"
alias notas="cd $NOTAS"

# --- 3. CONFIGURACIÓN DEL HISTORIAL ---
HISTFILE="$HOME/.zsh_history"
HISTSIZE=100000
SAVEHIST=100000
setopt append_history share_history hist_ignore_all_dups hist_reduce_blanks

# --- 4. ALIAS MODERNOS ---
alias c="clear"
alias ip="curl -s ifconfig.me && echo"
alias reload="source ~/.zshrc && echo 'ZSH Recargado! '"
alias cpp="clang++ -std=c++17 -Wall"

# Reemplazos Rust-based
alias ls="eza --icons=always --color=always --group-directories-first"
alias ll="eza -lh --icons=always --color=always --git --group-directories-first"
alias la="eza -lah --icons=always --color=always --git --group-directories-first"
alias tree="eza --tree --icons=always"
alias cat="bat"
alias grep="rg"

# --- 5. FUNCIONES PRO ---
mat() { cd "$SEMESTRE" && cd "$(ls | grep -i "$1" | head -1)"; }
mkcd() { mkdir -p "$1" && cd "$1"; }

# --- 6. AUTOCOMPLETADOS ---
fpath=($HOME/.docker/completions $fpath)
autoload -Uz compinit && compinit
source <(ng completion script 2>/dev/null) 

# --- 7. INTEGRACIONES CORE (El orden es vital) ---
# Mise (Gestor de versiones - Node, etc.)
eval "$(mise activate zsh)"

# Zoxide (Smart cd)
eval "$(zoxide init zsh)"
alias cd="z"

# FZF (Fuzzy Finder)
source <(fzf --zsh)

# Starship (Prompt)
eval "$(starship init zsh)"

# --- 8. PLUGINS VISUALES ---
source /opt/homebrew/share/zsh-autosuggestions/zsh-autosuggestions.zsh 2>/dev/null
source /opt/homebrew/share/zsh-syntax-highlighting/zsh-syntax-highlighting.zsh 2>/dev/null
