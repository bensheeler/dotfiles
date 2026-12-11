# Source from interactive Bash or Zsh after putting tools on PATH.
case $- in
  *i*) ;;
  *) return ;;
esac

if [ -n "${ZSH_VERSION-}" ]; then
  _dotfiles_shell=zsh
elif [ -n "${BASH_VERSION-}" ]; then
  _dotfiles_shell=bash
else
  return
fi

if command -v zoxide >/dev/null 2>&1; then
  eval "$(zoxide init "$_dotfiles_shell" --cmd cd)"
fi

if command -v starship >/dev/null 2>&1; then
  eval "$(starship init "$_dotfiles_shell")"
fi

unset _dotfiles_shell
