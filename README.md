# dotfiles

What a new Mac needs, in this order:

```sh
xcode-select --install
# install Homebrew, then:
brew bundle install --file=~/git/dotfiles/Brewfile
mkdir -p ~/.config
ln -s ~/git/dotfiles/nvim ~/.config/nvim
ln -s ~/git/dotfiles/tmux.conf ~/.tmux.conf
nvim   # lazy.nvim installs the plugins pinned in nvim/lazy-lock.json, Mason the language servers
```

The terminal fonts (MesloLGS NF, Fira Code) come with the Brewfile.

Not kept here, because this repository is public: `~/.zshrc`, `~/.zprofile`, `~/.gitconfig`, the iTerm2
settings (`~/Library/Preferences/com.googlecode.iterm2.plist`), SSH keys and `~/.aws`. Copy those from the
old machine by hand.
