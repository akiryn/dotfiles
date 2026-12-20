# Dotfiles

My personal Arch Linux configuration, managed with Git and GNU Stow.

## Environment

| Component | Application | Configuration |
| --- | --- | --- |
| Compositor | Niri | [.config/niri](.config/niri/) |
| Desktop shell | DankMaterialShell | [.config/dms](.config/dms/) |
| Terminal | Kitty | [.config/kitty](.config/kitty/) |
| Shell | Zsh | [.zshrc](.zshrc) |
| Prompt | Starship | [.config/starship.toml](.config/starship.toml) |
| Editor | Neovim | [.config/nvim](.config/nvim/) |
| File manager | Yazi | [.config/yazi](.config/yazi/) |
| System monitor | btop | [.config/btop](.config/btop/) |
| System information | Fastfetch | [.config/fastfetch](.config/fastfetch/) |
| Version control | Git | [.gitconfig](.gitconfig) |
| Git client | LazyGit | [.config/lazygit](.config/lazygit/) |
| Browser | Firefox Developer Edition | [firefox](firefox/) |
| Browser navigation | Tridactyl | [.config/tridactyl](.config/tridactyl/) |

## Installation

### Prerequisites

Install Git and GNU Stow.

```bash
sudo pacman -S --needed git stow
```

### Clone

```bash
git clone https://github.com/akiryn/dotfiles.git ~/dotfiles
cd ~/dotfiles
```

### Deploy

Review the configuration files and back up any existing files
that may conflict with the deployment.

Check `.gitconfig` before using it on another machine.

Preview changes:

```bash
stow -nv -t "$HOME" .
```

Create symbolic links:

```bash
stow -v -t "$HOME" .
```

GNU Stow manages configuration files under `.config/` and
home directory dotfiles.

Applications and their dependencies must be installed separately.

## Application setup

### Shell

Install the packages used by the Zsh configuration.

```bash
sudo pacman -S --needed \
    zsh \
    zsh-autosuggestions \
    zsh-syntax-highlighting \
    starship \
    fzf \
    zoxide
```

### Firefox

Firefox uses a separate deployment script because profile
directories are generated locally.

Follow the [Firefox setup guide](firefox/README.md) for dependencies,
profile initialization, extensions and keyboard shortcuts.

After initializing Firefox Developer Edition and closing Firefox,
run:

```bash
./scripts/setup-firefox.sh --dry-run
./scripts/setup-firefox.sh
./scripts/setup-firefox.sh --check
```

## Repository structure

```text
dotfiles/
├── .config/                Application configurations
├── firefox/                Firefox preferences and UI styles
├── scripts/                Deployment scripts
├── .gitconfig              Git configuration
├── .stow-local-ignore      Stow exclusion rules
├── .zshrc                  Zsh configuration
└── README.md
```

## Management

Run the following commands from the repository root.

```bash
cd ~/dotfiles
```

### Preview changes

```bash
stow -nv -t "$HOME" .
```

### Deploy configuration

```bash
stow -v -t "$HOME" .
```

### Restow configuration

```bash
stow -Rv -t "$HOME" .
```

### Remove symbolic links

```bash
stow -Dv -t "$HOME" .
```

The `firefox/` and `scripts/` directories are excluded from
GNU Stow through [.stow-local-ignore](.stow-local-ignore).

Firefox profile links are managed separately by
[setup-firefox.sh](scripts/setup-firefox.sh).

## Updating

Review local changes before updating the repository.

```bash
git status

git pull --ff-only

stow -nv -t "$HOME" .
stow -Rv -t "$HOME" .

./scripts/setup-firefox.sh --check
```

Restart affected applications after updating their configuration.

## Notes

- Review machine-specific settings before deploying to another computer.
- Keep credentials, API keys and personal browser data outside Git.
- Back up existing configurations before replacing them.
- Review generated desktop configuration changes before committing.
