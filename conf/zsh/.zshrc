stty stop ""

if [[ $OSTYPE == darwin* ]]; then ZSH_DARWIN=1; fi

alias zr='exec zsh'

. ~/.config/zsh/ps1
. ~/.config/zsh/env
. ~/.config/zsh/alias
. ~/.config/zsh/settings

. ~/.config/zsh/lib/autocomp-from-tmux.zsh
. ~/.config/zsh/sessions
. ~/.config/zsh/functions

[ -e ~/work/conf/scripts/profile ] && . ~/work/conf/scripts/profile

# http://unix.stackexchange.com/questions/71253/what-should-shouldnt-go-in-zshenv-zshrc-zlogin-zprofile-zlogout

# sdkman: put the current candidates on PATH directly and load sdkman-init.sh
# (about 20ms of forks) only when `sdk` is first run.
export SDKMAN_DIR="$HOME/.sdkman"
if [[ -s $SDKMAN_DIR/bin/sdkman-init.sh ]]; then
  for c in $SDKMAN_DIR/candidates/*/current(N); do
    path[${path[(i)$HOME/.nix-profile/bin]},0]=($c/bin)  # same spot sdkman-init uses
    export ${${c:h:t}:u}_HOME=$c
  done
  sdk() { unfunction sdk; source $SDKMAN_DIR/bin/sdkman-init.sh && sdk "$@"; }
fi
