#!/bin/zsh
# Symlink snort into /usr/local/bin so edits here take effect immediately.
emulate -L zsh
set -e

src=${0:A:h}/snort
dest=/usr/local/bin/snort

chmod +x $src

if [[ -w $(dirname $dest) ]]; then
  ln -sf $src $dest
else
  sudo ln -sf $src $dest
fi

print -r -- "linked $dest -> $src"
