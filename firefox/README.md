# Firefox

Firefox Developer Edition configuration for Arch Linux.

## Features

- Compact single-line toolbar
- Dynamically expanding address bar
- Native horizontal tabs
- Download button visible during downloads
- Minimal Firefox Home
- Nord browser theme
- Tridactyl keyboard navigation

## Structure

```text
firefox/
├── README.md
├── user.js
└── chrome/
    ├── userChrome.css
    └── oneline_toolbar.css
```

| File | Purpose |
| --- | --- |
| `user.js` | Firefox preferences |
| `chrome/userChrome.css` | Browser UI customization |
| `chrome/oneline_toolbar.css` | Single-line toolbar layout |
| `../scripts/setup-firefox.sh` | Profile deployment |
| `../.config/tridactyl/tridactylrc` | Tridactyl configuration |

## Installation

### Dependencies

```bash
sudo pacman -S --needed \
    firefox-developer-edition \
    python \
    procps-ng \
    stow \
    kitty \
    neovim \
    wl-clipboard
```

Install the Tridactyl native messenger from the AUR.

```bash
yay -S firefox-tridactyl-native-bin
```

### Initialize Firefox

Launch Firefox Developer Edition once to create its profile.

```bash
firefox-developer-edition
```

Close all Firefox instances before deployment.

### Deploy configuration

Run the following commands from the repository root.

```bash
cd ~/dotfiles

# Preview Stow deployment
stow -nv -t "$HOME" .

# Deploy general dotfiles, including Tridactyl
stow -v -t "$HOME" .

# Preview Firefox deployment
./scripts/setup-firefox.sh --dry-run

# Deploy Firefox configuration
./scripts/setup-firefox.sh

# Verify symbolic links
./scripts/setup-firefox.sh --check
```

The deployment script automatically detects the registered
`dev-edition-default` profile.

To deploy to another profile, locate its root directory using
`about:support` and specify the path manually.

```bash
./scripts/setup-firefox.sh --profile /path/to/profile
```

### Backups

Existing configuration files are backed up before replacement.

```text
${XDG_STATE_HOME:-~/.local/state}/firefox-setup/
```

Each backup contains a `profile-path` file identifying the original
profile directory.

Deployment manages only `user.js` and `chrome/`.

Restart Firefox after changing browser preferences or UI styles.

## Firefox Sync

Sign in to the Mozilla account and enable synchronization.

- Bookmarks
- History
- Passwords
- Open tabs
- Add-ons
- Settings

Extension-specific preferences may require manual restoration.

## Browser configuration

### Theme

Install and enable [Nord](https://addons.mozilla.org/en-US/firefox/addon/nord-firefox/).

### Firefox Home

Open `about:preferences#home`.

Set both new windows and new tabs to Firefox Home.

Keep the Firefox logo and search box enabled.

### Address bar

| Shortcut | Action |
| --- | --- |
| Ctrl+L | Expand and focus the address bar |
| Esc | Cancel address editing |

## Extensions

| Extension | Configuration |
| --- | --- |
| Tridactyl | Managed by dotfiles |
| Dark Reader | Extension settings sync |
| uBlock Origin | Default settings or manual backup |
| Global Speed | Manual configuration |
| KISS Translator | Manual configuration |
| Tampermonkey | Install userscripts |

### Tridactyl

Configuration file:

```text
~/.config/tridactyl/tridactylrc
```

Verify the native messenger and load the configuration on a normal
webpage.

```vim
:native
:findrc
:source
```

#### Custom keybindings

| Shortcut | Action |
| --- | --- |
| Alt+Q | Previous tab |
| Alt+W | Previously active tab |
| Alt+E | Next tab |
| Ctrl+Alt+Q | Move tab left |
| Ctrl+Alt+E | Move tab right |
| j | Scroll down five lines |
| k | Scroll up five lines |
| gb | Search bookmarks |
| gD | Duplicate and detach tab |
| ;u | Unhide elements |

#### Search engines

Use `o` to search in the current tab or `t` to search in a new tab.

```text
t gh niri
t aw firefox
t man pacman
t cpp std::vector
t rs tokio
```

| Category | Aliases |
| --- | --- |
| GitHub | `gh` repositories and general search, `ghc` code, `ghi` issues |
| Arch Linux | `aw` ArchWiki, `arch` packages, `aur` AUR, `man` manual pages |
| C++ | `cpp` cppreference |
| Python | `py` Python documentation |
| Rust | `cr` crates.io, `rs` docs.rs, `rust` standard library |
| Web development | `mdn` MDN Web Docs |
| Programming | `so` Stack Overflow |
| Research | `arxiv` arXiv, `scholar` Google Scholar |
| Community | `rd` Reddit |
| Media | `yt` YouTube, `bl` Bilibili |
| Reference | `wiki` Wikipedia, `wikicn` Chinese Wikipedia |
| Translation | `tr` Google Translate |
| Current website | `site` Google site search |

#### Visual search

Select text on a webpage and press `Space` followed by a search key.
Results open in a new tab.

| Shortcut | Search engine |
| --- | --- |
| Space g | Google |
| Space h | GitHub |
| Space s | Current website |
| Space a | ArchWiki |
| Space m | Arch Linux manual pages |
| Space c | cppreference |
| Space p | Python documentation |
| Space r | docs.rs |
| Space d | MDN Web Docs |
| Space t | Google Translate |
| Space w | Wikipedia |
| Space y | YouTube |

#### Quickmarks

| Destination | Current tab | New tab | New window |
| --- | --- | --- | --- |
| GitHub profile | `gog` | `gng` | `gwg` |
| ChatGPT | `goc` | `gnc` | `gwc` |

#### Useful built-in shortcuts

| Shortcut | Action |
| --- | --- |
| `b` / `B` | Search tabs in the current window / all windows |
| `O` | Edit the current URL |
| `T` | Edit the current URL and open it in a new tab |
| `gu` / `gU` | Navigate to the parent URL / site root |
| `F` | Open a link in a background tab |
| `;gb` | Open multiple links in background tabs |
| `;gd` | Open multiple links without loading them immediately |
| `;y` | Copy a link URL |
| `yy` | Copy the current URL |
| `yt` | Copy the page title |
| `ym` | Copy the current page as a Markdown link |
| `Ctrl+i` | Open the external editor in Insert mode |

Reload the configuration after editing `tridactylrc`.

```vim
:source
```

The complete configuration is maintained in
[tridactylrc](../.config/tridactyl/tridactylrc).

### Dark Reader

Enable settings synchronization in Dark Reader.

### Global Speed

Remove unused webpage shortcuts to avoid conflicts with Tridactyl.

| Shortcut | Action |
| --- | --- |
| Alt+A | Decrease speed by 0.5 |
| Alt+S | Reset speed to 1.0 |
| Alt+G | Increase speed by 0.5 |
| Alt+Z | Seek backward 10 seconds |
| Alt+X | Seek forward 5 seconds |

### KISS Translator

Configure extension shortcuts in:

```text
about:addons → Manage Extension Shortcuts
```

| Shortcut | Action |
| --- | --- |
| Ctrl+Alt+T | Toggle webpage translation |
| Ctrl+Alt+S | Open translation box |

Clear the shortcut for opening a separate translation window.

Reserve `Alt+Q` for Tridactyl and `Alt+D` for Firefox.

Selection translation preferences:

- Hide the translation button.

### Tampermonkey

Install the following userscripts:

- [Zhihu enhancement](https://greasyfork.org/scripts/419081)
- [知乎美化](https://greasyfork.org/scripts/412212)

## Maintenance

### Development dependencies

```bash
sudo pacman -S --needed shellcheck curl
```

### Verify deployment

```bash
./scripts/setup-firefox.sh --check
```

### Check deployment script

```bash
bash -n scripts/setup-firefox.sh
shellcheck scripts/setup-firefox.sh
```

### Check upstream toolbar changes

Run from the repository root.

```bash
diff -u firefox/chrome/oneline_toolbar.css \
    <(curl -fsSL https://raw.githubusercontent.com/MrOtherGuy/firefox-csshacks/master/chrome/oneline_toolbar.css)
```

Review upstream changes before updating the local stylesheet.

### Profile data

Firefox manages profile registration and personal browsing data.

Keep the following files and directories outside Git:

- `profiles.ini`
- `installs.ini`
- `prefs.js`
- `cookies.sqlite`
- `places.sqlite`
- `logins.json`
- `key4.db`
- `extensions/`
- `storage/`

## References

- [Firefox Developer Edition](https://www.mozilla.org/firefox/developer/)
- [Firefox CSS Hacks](https://github.com/MrOtherGuy/firefox-csshacks)
- [Tridactyl](https://github.com/tridactyl/tridactyl)
- [KISS Translator](https://github.com/fishjar/kiss-translator)
- [Global Speed](https://github.com/polywock/globalSpeed)
