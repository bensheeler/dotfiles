#!/usr/bin/env bash
# Run once on Blackwing. Keep the existing host config outside the repo.
set -euo pipefail
[[ $(hostname -s) == blackwing && $EUID != 0 ]]
config=$HOME/.ssh/config
include='    Include ~/code/dotfiles/ssh/blackwing.conf'
[[ -r $HOME/code/dotfiles/ssh/blackwing.conf && ! -L $config ]]
umask 077
mkdir -p "$HOME/.ssh"
systemctl --user enable --now ssh-agent.socket
if [[ ! -f $config ]] || ! grep -Fxq "$include" "$config"; then
  printf '\nHost *\n%s\n' "$include" >> "$config"
fi
