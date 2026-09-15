#!/bin/zsh
# Symlink snort into /usr/local/bin so edits here take effect immediately.
emulate -L zsh
set -e

src=${0:A:h}/snort
dest=/usr/local/bin/snort
dest_dir=${dest:h}

chmod +x "$src"

if [[ -d $dest_dir && -w $dest_dir ]]; then
  ln -sf "$src" "$dest"
else
  sudo mkdir -p "$dest_dir"
  sudo ln -sf "$src" "$dest"
fi

print -r -- "linked $dest -> $src"
