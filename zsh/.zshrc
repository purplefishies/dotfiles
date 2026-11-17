# Enable Powerlevel10k instant prompt. Should stay close to the top of ~/.zshrc.
# Initialization code that may require console input (password prompts, [y/n]
# confirmations, etc.) must go above this block; everything else may go below.
# if [[ -r "${XDG_CACHE_HOME:-$HOME/.cache}/p10k-instant-prompt-${(%):-%n}.zsh" ]]; then
#   source "${XDG_CACHE_HOME:-$HOME/.cache}/p10k-instant-prompt-${(%):-%n}.zsh"
# fi

# Powerlevel10k is opt-in. Its instant-prompt cache must not be loaded here,
# because the default theme below is the custom "dst" prompt.

# If you come from bash you might have to change your $PATH.
# export PATH=$HOME/bin:/usr/local/bin:$PATH

[[ $TERM == "dumb" ]] && unsetopt zle && PS1='$ ' && return
export ZSH_DISABLE_COMPFIX=true
# Path to your oh-my-zsh installation.
export ZSH="$HOME/.oh-my-zsh"
if [[ -f $HOME/.oh-my-zsh/plugins/git-prompt.zsh/git-prompt.zsh   ]] ; then
	source $HOME/.oh-my-zsh/plugins/git-prompt.zsh/git-prompt.zsh                         

fi
export COMPLETION_WAITING_DOTS=false
export XDG_CONFIG_HOME=$HOME/.config

# Set name of the theme to load --- if set to "random", it will
# load a random theme each time oh-my-zsh is loaded, in which case,
# to know which specific one was loaded, run: echo $RANDOM_THEME
# See https://github.com/ohmyzsh/ohmyzsh/wiki/Themes
##ZSH_THEME="robbyrussell"
#ZSH_THEME="robbyrussell"
ZSH_THEME="dst"
## Set list of themes to pick from when loading at random
# Setting this variable when ZSH_THEME=random will cause zsh to load
# a theme from this variable instead of looking in $ZSH/themes/
# If set to an empty array, this variable will have no effect.
ZSH_THEME_RANDOM_CANDIDATES=( "robbyrussell" "agnoster" "candy" "dst" )

alias ztheme='(){ export ZSH_THEME="$@" && source $ZSH/oh-my-zsh.sh }'

# Uncomment the following line to use case-sensitive completion.
# CASE_SENSITIVE="true"
CASE_SENSITIVE=true

# Uncomment the following line to use hyphen-insensitive completion.
# Case-sensitive completion must be off. _ and - will be interchangeable.
# HYPHEN_INSENSITIVE="true"

# Uncomment one of the following lines to change the auto-update behavior
# zstyle ':omz:update' mode disabled  # disable automatic updates
# zstyle ':omz:update' mode auto      # update automatically without asking
# zstyle ':omz:update' mode reminder  # just remind me to update when it's time

# Uncomment the following line to change how often to auto-update (in days).
# zstyle ':omz:update' frequency 13

# Uncomment the following line if pasting URLs and other text is messed up.
# DISABLE_MAGIC_FUNCTIONS="true"

# Uncomment the following line to disable colors in ls.
# DISABLE_LS_COLORS="true"

# Uncomment the following line to disable auto-setting terminal title.
# DISABLE_AUTO_TITLE="true"

# Uncomment the following line to enable command auto-correction.
# ENABLE_CORRECTION="true"

# Uncomment the following line to display red dots whilst waiting for completion.
# You can also set it to another string to have that shown instead of the default red dots.
# e.g. COMPLETION_WAITING_DOTS="%F{yellow}waiting...%f"
# Caution: this setting can cause issues with multiline prompts in zsh < 5.7.1 (see #5765)
# COMPLETION_WAITING_DOTS="true"

# Uncomment the following line if you want to disable marking untracked files
# under VCS as dirty. This makes repository status check for large repositories
# much, much faster.
# DISABLE_UNTRACKED_FILES_DIRTY="true"

# Uncomment the following line if you want to change the command execution time
# stamp shown in the history command output.
# You can set one of the optional three formats:
# "mm/dd/yyyy"|"dd.mm.yyyy"|"yyyy-mm-dd"
# or set a custom format using the strftime function format specifications,
# see 'man strftime' for details.
HIST_STAMPS="yyyy-mm-dd"
HISTFILE=$HOME/.zsh_history

setopt BANG_HIST
unsetopt HIST_VERIFY

export HISTTIMEFORMAT="[%F %T] "

setopt EXTENDED_HISTORY
setopt INC_APPEND_HISTORY
setopt HIST_FIND_NO_DUPS
setopt HIST_IGNORE_ALL_DUPS
unsetopt HIST_IGNORE_SPACE
autoload -Uz add-zsh-hook
_ignore_tabbed_history() {
    local line=${1%$'\n'}
    [[ $line == $'\t'* ]] && return 1

    local leading=${line%%[!$' \t']*}
    local normalized=${line#$leading}
    if [[ $normalized != $line ]]; then
        print -sr -- "$normalized"
        return 1
    fi
    return 0
}
add-zsh-hook zshaddhistory _ignore_tabbed_history
setopt HIST_NO_FUNCTIONS 
setopt nonomatch
setopt no_hist_verify

# Zsh keeps HISTSIZE entries in memory and writes SAVEHIST entries to HISTFILE.
# Set both before Oh My Zsh loads so its lower defaults do not take effect.
HISTSIZE=1000000000
SAVEHIST=1000000000
export HISTCONTROL=ignorespace
export HISTORY_IGNORE="ls*|ll*|more *|fortune|lless *|pwd|history|history *|source .bashrc|clear_last_history|tmux *attach|reboot|restart|sudo*reboot|ssh"

export MODULEPATH=$HOME/Modules

if [[ -f  $HOME/Tools/Modules/init/zsh ]] ; then
    source $HOME/Tools/Modules/init/zsh
elif [[ -f /usr/share/modules/init/zsh ]] ; then
    source /usr/share/modules/init/zsh
else
fi




# Would you like to use another custom folder than $ZSH/custom?
# ZSH_CUSTOM=/path/to/new-custom-folder

if [[ -f ${LS_COLOR_FILE} ]] ; then
    eval $(dircolors -b $LS_COLOR_FILE)
else 
    eval $(dircolors -b $HOME/.ls_colors )
fi

zstyle ':completion:*' list-colors ${(s.:.)LS_COLORS}

#export GIT_PROMPT_MODE="OLD"
export GIT_PROMPT_MODE="NEW"

container_plugin_for_os() {
    local ID="" ID_LIKE=""

    [[ -r /etc/os-release ]] && source /etc/os-release

    case "${ID:l}" in
        ubuntu)
            print -r -- docker
            ;;
        almalinux|rhel|redhat)
            print -r -- podman
            ;;
        *)
            print -r -- podman
            ;;
    esac
}

container_plugin="$(container_plugin_for_os)"
unset -f container_plugin_for_os

if [[ "${GIT_PROMPT_MODE}" == "OLD" ]] ; then
    plugins=(git git-prompt virtualenv zshmarks)
else 
    if [[ -n $(command -v fzf) ]] ; then
        plugins=(git virtualenv fzf zshmarks zsh-autosuggestions "$container_plugin" ssh zoxide git-prompt zsh-syntax-highlighting)
    else
        plugins=(git virtualenv zshmarks zsh-autosuggestions "$container_plugin" ssh zoxide git-prompt zsh-syntax-highlighting )
    fi
fi

setopt correct
export FZF_COMPLETION_TRIGGER="**"
fpath+=(~/.zfunc)
source $ZSH/oh-my-zsh.sh



PERL5LIB="$HOME/perl5/lib/perl5${PERL5LIB:+:${PERL5LIB}}"; 
export PERL5LIB;

if [[ -f /.dockerenv ]] ; then
   echo -ne ""
   export PATH="$PATH:/usr/share/cmake-3.28.0-rc1-linux-aarch64/bin"
fi



# fzf is initialized by the Oh My Zsh plugin above.



bindkey '^G' emacs-forward-word
bindkey '^F' emacs-backward-word
bindkey '^B' backward-kill-word
bindkey '^N' kill-word

if [[ -f "$HOME/.emacs.d/key-bindings.el" ]] ; then
    EXTRA=" --eval '(load-file  (concat (getenv \"HOME\") \"/.emacs.d/bash-edit.el\"))' "
else 
    EXTRA=""
fi

if [ "$DISPLAY" ] ; then
    export EDITOR="$(which emacs) ${EXTRA} -q -nw "
    export ALTERNATE_EDITOR="emacs -q "      
    export VISUAL="$(which emacs) ${EXTRA} -q -nw "
else 
    export ALTERNATE_EDITOR=""      
    export EDITOR="$(which emacs) ${EXTRA} -q -nw "
    export VISUAL="$(which emacs) ${EXTRA} -q -nw "
fi

export TEXINPUTS="$HOME/Latex://;"


export RIPGREP_CONFIG_PATH=$HOME/.ripgreprc

if [[ -f "$HOME/.bash_stuff/cdargs/cdargs-bash.sh" ]] ; then
    source $HOME/.bash_stuff/cdargs/cdargs-bash.sh
elif [[ -f "/usr/share/doc/cdargs/examples/cdargs-bash.sh" ]] ; then
    source "/usr/share/doc/cdargs/examples/cdargs-bash.sh"
fi

#NEWLINE=${NEWLINE:-'\n'}

is_inside_docker() {
    # Real container marker
    if [[ -f /.dockerenv ]]; then
        return 0
    fi

    # Only check cgroup if not in WSL
    if grep -qEi 'microsoft|wsl' /proc/version &>/dev/null; then
        return 1
    fi

    # Check container-like cgroups
    if [[ -r /proc/1/cgroup ]]; then
        if grep -qE 'docker|kubepods|containerd|/lxc/' /proc/1/cgroup 2>/dev/null; then
            return 0
        fi
    fi

    return 1
}


if [[ "${GIT_PROMPT_MODE}" == "OLD" ]] ; then
    export RPROMPT='%{%F{167}%}%*%{$reset_color%}'
    export PROMPT='%(?,,%{$fg[red]%}FAIL%{$reset_color%}${NEWLINE})${NEWLINE}%{%F{197}%}$(virtualenv_prompt_info)%{$reset_color%}%{%F{147}%}%m%{$reset_color%}%{$reset_color%} %{%F{255}%}%1d%{$reset_color%} $(git_super_status)${NEWLINE}%F{241}%% %F{reset_color}'

else
    if is_inside_docker ;  then
        DOCKERPROMPT="%{$reset_color%}%{%F{23}%}🐳 :${DOCKER_CONTAINER_NAME} %F{reset_color}"
        unsetopt HIST_SAVE_BY_COPY
        export PROMPT_COLOR=${PROMPT_COLOR:-228}
    else
        nodocker=1
        DOCKERPROMPT=""
    fi
    export RPROMPT='%{%F{167}%}%*%{$reset_color%}'
    export RPROMPT=''
    export PROMPT_COLOR=${PROMPT_COLOR:-147}
    if [[ -z "${PROMPT_STRING}" ]] ; then
        export PROMPT_STRING="%m"
    fi

    export PROMPT='%(?,,%{$fg[red]%}FAIL%{$reset_color%}${NEWLINE})${NEWLINE}%{%F{197}%}${DOCKERPROMPT}$(virtualenv_prompt_info)%{$reset_color%}%{%F{'"${PROMPT_COLOR}"'}%}${PROMPT_STRING}%{$reset_color%}%{$reset_color%} %{$DIRECTORY_COLOR%}%1d%{$reset_color%} $(gitprompt)${NEWLINE}%F{241}%% %F{reset_color}'
    export ZSH_GIT_PROMPT_SHOW_STASH=1
    export ZSH_THEME_GIT_PROMPT_UNSTAGED="%{$fg[blue]%}✚"
fi



if [[ -f $HOME/.bash_work ]]
then
    source $HOME/.bash_work
fi

ZSH_THEME_GIT_PROMPT_PREFIX="("
ZSH_THEME_GIT_PROMPT_SUFFIX=")"
ZSH_THEME_GIT_PROMPT_SEPARATOR="|"
ZSH_THEME_GIT_PROMPT_BRANCH="%{%F{35}%}"
ZSH_THEME_GIT_PROMPT_STAGED="%{$fg[red]%}%{●%G%}"
ZSH_THEME_GIT_PROMPT_CONFLICTS="%{$fg[red]%}%{✖%G%}"
ZSH_THEME_GIT_PROMPT_CHANGED="%{$fg[blue]%}%{✚%G%}"
ZSH_THEME_GIT_PROMPT_DELETED="%{$fg[blue]%}%{-%G%}"
ZSH_THEME_GIT_PROMPT_BEHIND="%{↓%G%}"
ZSH_THEME_GIT_PROMPT_AHEAD="%{↑%G%}"
ZSH_THEME_GIT_PROMPT_UNTRACKED="%{$fg[cyan]%}%{…%G%}"
ZSH_THEME_GIT_PROMPT_STASHED="%{$fg_bold[yellow]%}%{⚑%G%}"
ZSH_THEME_GIT_PROMPT_CLEAN="%{$fg_bold[green]%}%{✔%G%}"
ZSH_THEME_GIT_PROMPT_UPSTREAM_SEPARATOR="->"

#source $HOME/completion.zsh
#source $HOME/key-bindings.zsh
#bindkey '^[[A' fzf-history-widget
#bindkey "^A" beginning-of-line
#bindkey "^[A" accept-and-hold
#bindkey "^[OA" up-line-or-beginning-search
#bindkey "^[[1;2A" up-line-or-history
if [[ -f $HOME/.secrets ]] ; then
    source $HOME/.secrets
fi

bindkey '^W' kill-region

export XDG_CONFIG_HOME=$HOME/.config

if [[ -f $HOME/.functions ]] 
then
    source $HOME/.functions
fi

if [[ -f $HOME/.alias ]] ; then
    source $HOME/.alias
fi


# Oh My Zsh initializes completion.



#zstyle ':completion:*' menu select

export NVM_DIR="$HOME/.config/nvm"
[ -s "$NVM_DIR/nvm.sh" ] && source  "$NVM_DIR/nvm.sh"  # This loads nvm
[ -s "$NVM_DIR/bash_completion" ] && source  "$NVM_DIR/bash_completion"  # This loads nvm bash_completion

if [[ -f $HOME/.zshrc_work ]] ; then
    source $HOME/.zshrc_work
fi


# >>> juliaup initialize >>>

# !! Contents within this block are managed by juliaup !!

path=("${HOME}/.juliaup/bin" $path)
export PATH
# Tab completion for juliaup and julia channel selection
[ -f "${HOME}/.julia/juliaup/completions/zsh.zsh" ] && source "${HOME}/.julia/juliaup/completions/zsh.zsh"

# <<< juliaup initialize <<<
export PATH="/home/jdamon/bin:$PATH"

export DISABLE_AUTO_TITLE="true"
# ZSH_THEME="dst". Repeated calls simply reload the existing P10k prompt.
enable-p10k() {
    local p10k_theme="$ZSH/custom/themes/powerlevel10k/powerlevel10k.zsh-theme"

    if [[ ! -r "$p10k_theme" ]]; then
        print -u2 -- "Powerlevel10k theme not found: $p10k_theme"
        return 1
    fi

    if (( $+functions[p10k] )); then
        p10k reload
        return
    fi

    source "$p10k_theme"
    [[ -r "$HOME/.p10k.zsh" ]] && source "$HOME/.p10k.zsh"
}
if [[ -o interactive && -r "$HOME/Quotes.txt" ]] \
  && (( $+commands[awk] && $+commands[cowsay] )) \
  && [[ -x $HOME/.local/bin/lolcat ]]; then
    awk '
      function consider_quote() {
          # Ignore padding around each quote, then select one uniformly.
          while (current ~ /^[[:space:]]*\n/) sub(/^[[:space:]]*\n/, "", current)
          while (current ~ /\n[[:space:]]*$/) sub(/\n[[:space:]]*$/, "", current)
          if (current ~ /[^[:space:]]/) {
              ++count
              if (int(rand() * count) == 0) selected = current
          }
          current = ""
      }

      BEGIN { srand() }
      /^[[:space:]]*%[[:space:]]*$/ { consider_quote(); next }
      { current = current (current == "" ? "" : "\n") $0 }
      END {
          consider_quote()
          if (count) print selected
      }
    ' \
      "$HOME/Quotes.txt" \
      | cowsay -f tux \
      | $HOME/.local/bin/lolcat --truecolor
fi

# or edit ~/.p10k.zsh.
[[ ! -f ~/.p10k.zsh ]] || source ~/.p10k.zsh

if [[ -z "$SSH_AUTH_SOCK" ]]; then
    export SSH_AUTH_SOCK="$XDG_RUNTIME_DIR/ssh-agent.socket"
fi
