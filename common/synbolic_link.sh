#!/bin/sh

mkdir -p ~/.config

# ghostty
mkdir -p ~/.config/ghostty
ln -sf ~/dotfiles/common/ghostty/config ~/.config/ghostty/config
ln -sf ~/dotfiles/common/ghostty/toggle-opacity.sh ~/.config/ghostty/toggle-opacity.sh

# wezterm
mkdir ~/.config/wezterm
ln -sf ~/dotfiles/common/wezterm/wezterm.lua ~/.config/wezterm/wezterm.lua

# rex
mkdir -p ~/.config/rex
ln -sf ~/dotfiles/common/rex/init.lua ~/.config/rex/init.lua
ln -sf ~/dotfiles/common/rex/Iceberg.itermcolors ~/.config/rex/Iceberg.itermcolors

# starship
ln -sf ~/dotfiles/common/starship/starship.toml ~/.config/starship.toml

# tmux
git clone https://github.com/tmux-plugins/tpm ~/.tmux/plugins/tpm
ln -sf ~/dotfiles/common/tmux/.tmux.conf ~/.tmux.conf
# tmux-nerd-font-window-name config
mkdir -p ~/.config/tmux
ln -sf ~/dotfiles/common/tmux/tmux-nerd-font-window-name.yml ~/.config/tmux/tmux-nerd-font-window-name.yml

# zellij
mkdir ~/.config/zellij
ln -sf ~/dotfiles/common/zellij/zellij.kdl ~/.config/zellij/zellij.kdl

# pet
mkdir ~/.config/pet
ln -sf ~/dotfiles/common/pet/config.toml ~/.config/pet/config.toml
ln -sf ~/dotfiles/common/pet/my_snippet.toml ~/.config/pet/my_snippet.toml
touch ~/.config/pet/snippet.toml

# codex
mkdir -p ~/.codex
ln -sf ~/dotfiles/common/claude/CLAUDE.md ~/.codex/AGENTS.md
python3 ~/dotfiles/common/codex/sync_config.py || exit 1
ln -sf ~/dotfiles/common/claude/skills ~/.codex/skills

# claude
mkdir -p ~/.claude
ln -sf ~/dotfiles/common/claude/CLAUDE.md ~/.claude/CLAUDE.md
ln -sf ~/dotfiles/common/claude/skills ~/.claude/skills
ln -sf ~/dotfiles/common/claude/scripts ~/.claude/scripts
ln -sf ~/dotfiles/common/claude/settings.json ~/.claude/settings.json
ln -sf ~/dotfiles/common/claude/statusline-command.sh ~/.claude/statusline-command.sh

# python linters
ln -sf ~/dotfiles/common/python/pylintrc ~/.config/pylintrc
ln -sf ~/dotfiles/common/python/pycodestyle ~/.config/pycodestyle
ln -sf ~/dotfiles/common/python/flake8 ~/.config/flake8

# bookokrat (EPUB reader)
mkdir -p ~/.config/bookokrat
ln -sf ~/dotfiles/common/bookokrat/config.yaml ~/.config/bookokrat/config.yaml

# eza (modern ls)
mkdir -p ~/.config/eza
ln -sf ~/dotfiles/common/eza/theme.yml ~/.config/eza/theme.yml

# bat (cat replacement)
mkdir -p ~/.config/bat/themes
ln -sf ~/dotfiles/common/bat/config ~/.config/bat/config
ln -sf ~/dotfiles/common/bat/themes/Iceberg.tmTheme ~/.config/bat/themes/Iceberg.tmTheme
if command -v bat >/dev/null 2>&1; then
  bat cache --build >/dev/null
fi

# git global ignore
mkdir -p ~/.config/git
ln -sf ~/dotfiles/common/git/ignore ~/.config/git/ignore

# gitconfig
ln -sf ~/dotfiles/common/git/.gitconfig ~/.gitconfig
if [ ! -f ~/.gitconfig.local ]; then
  echo "Creating ~/.gitconfig.local..."
  cat >~/.gitconfig.local <<EOF
[user]
  name = YOUR_NAME
  email = YOUR_EMAIL
EOF
  echo "Please edit ~/.gitconfig.local to set your name and email"
fi

# lazygit
if [ "$(uname)" = "Darwin" ]; then
  # macOS
  mkdir -p "$HOME/Library/Application Support/lazygit"
  ln -sf ~/dotfiles/common/lazygit/config.yml "$HOME/Library/Application Support/lazygit/config.yml"
else
  # Linux
  mkdir -p ~/.config/lazygit
  ln -sf ~/dotfiles/common/lazygit/config.yml ~/.config/lazygit/config.yml
fi
