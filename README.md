# Dotfiles

My personal configuration files for Arch Linux, managed with Git and GNU Stow.

## Configurations

| Application | Configuration |
| --- | --- |
| Zsh | `.zshrc` |
| Kitty | `.config/kitty/` |
| Neovim | `.config/nvim/` |
| Starship | `.config/starship.toml` |
| Tridactyl | `.config/tridactyl/` |

## Installation

Install GNU Stow:

```bash
sudo pacman -S --needed git stow
```

Clone the repository:

```bash
git clone <repository-url> ~/dotfiles
cd ~/dotfiles
```

Preview deployment:

```bash
stow -nv -t "$HOME" .
```

Deploy configurations:

```bash
stow -v -t "$HOME" .
```

## Management

```bash
# Deploy configurations
stow -v .

# Remove symbolic links
stow -Dv .

# Restow configurations
stow -Rv .

# Preview changes
stow -nv .
```

Back up existing configuration files before deployment.
