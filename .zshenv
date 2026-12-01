if [[ -f "$HOME/.config/zsh/secrets.zsh" ]]; then
  source "$HOME/.config/zsh/secrets.zsh"
fi

# Make user-installed binaries available to non-interactive shells too
if [[ -d "$HOME/.local/bin" ]]; then
  export PATH="$HOME/.local/bin:$PATH"
fi

# Volta-managed Node, npm, npx and global CLIs
if [[ -d "$HOME/.volta/bin" ]]; then
  export PATH="$HOME/.volta/bin:$PATH"
fi

# `rm` is routed to safe-rm (trash) by the ~/.local/bin/rm symlink, so the
# behaviour is identical in interactive and non-interactive shells and in
# bash/sh scripts. Use /bin/rm for a permanent delete.
if [[ -x "$HOME/.local/bin/safe-rm" && ! -e "$HOME/.local/bin/rm" ]]; then
  ln -sf safe-rm "$HOME/.local/bin/rm" 2>/dev/null
fi
