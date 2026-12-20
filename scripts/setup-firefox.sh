#!/usr/bin/env bash

set -euo pipefail

# Paths
SCRIPT_DIR="$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd -P)"
REPO_DIR="$(dirname -- "$SCRIPT_DIR")"
FIREFOX_DIR="$REPO_DIR/firefox"

BACKUP_ROOT="${XDG_STATE_HOME:-$HOME/.local/state}/firefox-setup"
BACKUP_DIR=""

# Options
PROFILE=""
DRY_RUN=false
CHECK_ONLY=false

# Output
info() {
  printf '[INFO] %s\n' "$*"
}

success() {
  printf '[ OK ] %s\n' "$*"
}

warn() {
  printf '[WARN] %s\n' "$*" >&2
}

die() {
  printf '[ERROR] %s\n' "$*" >&2
  exit 1
}

usage() {
  cat <<'EOF'
Usage: setup-firefox.sh [OPTIONS]

Deploy Firefox dotfiles to Firefox Developer Edition.

Options:
  --profile PATH   Use a specific Firefox profile directory
  --dry-run        Preview changes without modifying files
  --check          Check existing symbolic links
  -h, --help       Show this help message

Examples:
  ./scripts/setup-firefox.sh
  ./scripts/setup-firefox.sh --check
  ./scripts/setup-firefox.sh --dry-run
  ./scripts/setup-firefox.sh --profile /path/to/profile
EOF
}

# Parse arguments
while (($# > 0)); do
  case "$1" in
  --profile)
    [[ $# -ge 2 && -n "$2" ]] ||
      die "--profile requires a directory"
    PROFILE="$2"
    shift 2
    ;;
  --dry-run)
    DRY_RUN=true
    shift
    ;;
  --check)
    CHECK_ONLY=true
    shift
    ;;
  -h | --help)
    usage
    exit 0
    ;;
  *)
    die "Unknown option: $1"
    ;;
  esac
done

if $DRY_RUN && $CHECK_ONLY; then
  die "--dry-run and --check cannot be used together"
fi

# Find the registered Developer Edition profile
find_profile() {
  python3 - <<'PY'
import configparser
import os
import sys
from pathlib import Path

home = Path.home()
config = Path(os.environ.get("XDG_CONFIG_HOME") or home / ".config")

roots = [
    config / "mozilla/firefox",
    home / ".mozilla/firefox",
]

profiles = set()

for root in roots:
    ini = root / "profiles.ini"

    if not ini.is_file():
        continue

    parser = configparser.ConfigParser(interpolation=None)

    with ini.open(encoding="utf-8") as f:
        parser.read_file(f)

    for section in parser.sections():
        if not section.startswith("Profile"):
            continue

        entry = parser[section]

        if entry.get("Name") != "dev-edition-default":
            continue

        path = entry.get("Path")

        if not path:
            continue

        profile = Path(path)

        if entry.get("IsRelative", "1") == "1":
            profile = root / profile

        if not profile.is_absolute():
            continue

        if profile.is_dir() and (profile / "prefs.js").is_file():
            profiles.add(profile.resolve())

if len(profiles) != 1:
    print(
        f"Found {len(profiles)} matching Developer Edition profiles.",
        file=sys.stderr,
    )
    print("Specify the target with --profile PATH.", file=sys.stderr)
    sys.exit(1)

print(profiles.pop())
PY
}

# Validate repository files
[[ -f "$FIREFOX_DIR/user.js" ]] ||
  die "Missing firefox/user.js"

[[ -f "$FIREFOX_DIR/chrome/userChrome.css" ]] ||
  die "Missing firefox/chrome/userChrome.css"

[[ -f "$FIREFOX_DIR/chrome/oneline_toolbar.css" ]] ||
  die "Missing firefox/chrome/oneline_toolbar.css"

# Resolve the target profile
if [[ -z "$PROFILE" ]]; then
  command -v python3 >/dev/null 2>&1 ||
    die "python3 is required for profile detection"

  PROFILE="$(find_profile)"
fi

[[ -d "$PROFILE" ]] ||
  die "Profile directory does not exist: $PROFILE"

PROFILE="$(realpath -e -- "$PROFILE")"

[[ -f "$PROFILE/prefs.js" ]] ||
  die "Invalid Firefox profile: prefs.js not found"

[[ "$PROFILE" != "$FIREFOX_DIR" ]] ||
  die "Profile cannot be the configuration source"

info "Repository: $REPO_DIR"
info "Profile:    $PROFILE"

# Check whether a link already points to the correct source
is_correct_link() {
  local source="$1"
  local target="$2"

  [[ -L "$target" && "$target" -ef "$source" ]]
}

# Check deployment status
check_links() {
  local failed=0
  local name source target

  for name in user.js chrome; do
    source="$FIREFOX_DIR/$name"
    target="$PROFILE/$name"

    if is_correct_link "$source" "$target"; then
      success "$name -> $source"
    elif [[ -L "$target" ]]; then
      warn "$name points to: $(readlink -- "$target")"
      failed=1
    elif [[ -e "$target" ]]; then
      warn "$name exists but is not a symbolic link"
      failed=1
    else
      warn "$name is missing"
      failed=1
    fi
  done

  return "$failed"
}

if $CHECK_ONLY; then
  if check_links; then
    success "Firefox configuration is up to date"
    exit 0
  fi

  die "Firefox configuration needs attention"
fi

# Create a private backup directory when needed
create_backup_dir() {
  if [[ -n "$BACKUP_DIR" ]]; then
    return
  fi

  (umask 077 && mkdir -p -- "$BACKUP_ROOT")

  BACKUP_DIR="$(mktemp -d \
    "$BACKUP_ROOT/$(date +%Y%m%d-%H%M%S)-XXXXXX")"

  printf '%s\n' "$PROFILE" >"$BACKUP_DIR/profile-path"

  info "Backup: $BACKUP_DIR"
}

# Deploy one configuration item
deploy_link() {
  local name="$1"
  local source="$FIREFOX_DIR/$name"
  local target="$PROFILE/$name"

  if is_correct_link "$source" "$target"; then
    success "$name is already linked"
    return
  fi

  if [[ -e "$target" || -L "$target" ]]; then
    if $DRY_RUN; then
      info "Would back up: $target"
    else
      create_backup_dir
      mv -- "$target" "$BACKUP_DIR/$name"
      success "Backed up $name"
    fi
  fi

  if $DRY_RUN; then
    info "Would link: $target -> $source"
    return
  fi

  if ! ln -sT -- "$source" "$target"; then
    if [[ -n "$BACKUP_DIR" ]] &&
      [[ -e "$BACKUP_DIR/$name" || -L "$BACKUP_DIR/$name" ]] &&
      [[ ! -e "$target" && ! -L "$target" ]]; then
      mv -- "$BACKUP_DIR/$name" "$target"
      warn "Restored original $name"
    fi

    die "Failed to link $name"
  fi

  success "Linked $name -> $source"
}

# Deploy configuration
if $DRY_RUN; then
  info "Dry run: no files will be modified"
else
  if is_correct_link "$FIREFOX_DIR/user.js" "$PROFILE/user.js" &&
    is_correct_link "$FIREFOX_DIR/chrome" "$PROFILE/chrome"; then
    success "Firefox configuration is already up to date"
    exit 0
  fi

  command -v pgrep >/dev/null 2>&1 ||
    die "pgrep is required to check Firefox processes"

  if pgrep -u "$UID" -x firefox >/dev/null; then
    die "Close Firefox before deploying configuration"
  fi
fi

deploy_link user.js
deploy_link chrome

if $DRY_RUN; then
  success "Dry run completed"
else
  check_links
  success "Firefox configuration deployed successfully"
fi
