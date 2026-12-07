#!/usr/bin/env bash
# ClaspShell one-line installer for macOS / Linux.
# Usage: curl -fsSL https://raw.githubusercontent.com/GlimmaryKarlR/ClaspOs-Releases/main/install.sh | bash
set -euo pipefail

REPO_SLUG="GlimmaryKarlR/ClaspOs-Releases"
VERSION="${CLASPOS_VERSION:-}"
INSTALL_DIR="${CLASPOS_INSTALL_DIR:-$HOME/.claspos}"
BIN_DIR="$INSTALL_DIR/bin"

info() { printf '\033[0;34m▸\033[0m %s\n' "$*"; }
ok()   { printf '\033[0;32m✓\033[0m %s\n' "$*"; }
warn() { printf '\033[0;33m!\033[0m %s\n' "$*"; }
err()  { printf '\033[0;31m✗\033[0m %s\n' "$*" >&2; exit 1; }
quote_sh() { printf '%s' "$1" | sed "s/'/'\\\\''/g"; }

command -v curl >/dev/null 2>&1 || err "curl is required"

OS="$(uname -s)"
ARCH="$(uname -m)"
case "$OS" in
  Darwin) PLATFORM="mac" ;;
  Linux)  PLATFORM="linux" ;;
  *) err "Unsupported OS: $OS" ;;
esac

case "$ARCH" in
  arm64|aarch64) ARCH_NAME="arm64" ;;
  x86_64|amd64)  ARCH_NAME="x64" ;;
  *) err "Unsupported architecture: $ARCH" ;;
esac

# Detect Apple Silicon running under Rosetta 2 so we install the native build.
if [ "$PLATFORM" = "mac" ] && [ "$ARCH_NAME" = "x64" ]; then
  if [ "$(sysctl -n sysctl.proc_translated 2>/dev/null || echo 0)" = "1" ]; then
    ARCH_NAME="arm64"
  fi
fi

if [ "$PLATFORM" = "linux" ] && [ "$ARCH_NAME" != "x64" ]; then
  err "Linux builds are currently x64 only (detected: $ARCH)"
fi

# Resolve the exact version from the latest release. GitHub's
# /releases/latest/download/ endpoint requires the exact asset filename, and
# our assets are versioned — so follow the /releases/latest redirect first
# (avoids GitHub API rate limits) and fall back to the JSON API if needed.
VERSION="${VERSION#v}"
if [ -z "$VERSION" ]; then
  LATEST_URL=$(curl -fsSLI -o /dev/null -w '%{url_effective}' "https://github.com/$REPO_SLUG/releases/latest" 2>/dev/null || true)
  VERSION=$(printf '%s' "$LATEST_URL" | sed -n 's#.*/releases/tag/v\{0,1\}\([^/?#]*\).*#\1#p')
fi
if [ -z "$VERSION" ]; then
  VERSION=$(curl -fsSL "https://api.github.com/repos/$REPO_SLUG/releases/latest" \
    | tr -d '\n' | sed -n 's/.*"tag_name"[[:space:]]*:[[:space:]]*"v\{0,1\}\([^"]*\)".*/\1/p')
fi
[ -n "$VERSION" ] || err "Could not determine the latest ClaspOS version"
BASE="https://github.com/$REPO_SLUG/releases/download/v${VERSION}"

case "$PLATFORM" in
  mac)
    if [ "$ARCH_NAME" = "arm64" ]; then
      ASSET="ClaspOs-${VERSION}-mac-applesilicon.dmg"
    else
      ASSET="ClaspOs-${VERSION}-mac-intel.dmg"
    fi
    ;;
  linux)
    ASSET="ClaspOs-${VERSION}-linux.AppImage"
    ;;
esac

TMP_DIR="$(mktemp -d "${TMPDIR:-/tmp}/claspos-install.XXXXXX")"
MOUNT_DIR="$TMP_DIR/mnt"
MOUNTED=0

cleanup() {
  if [ "$MOUNTED" -eq 1 ]; then
    hdiutil detach "$MOUNT_DIR" >/dev/null 2>&1 || hdiutil detach "$MOUNT_DIR" -force >/dev/null 2>&1 || true
  fi
  if [ -n "${TMP_DIR:-}" ] && [ -d "$TMP_DIR" ]; then
    rm -rf "$TMP_DIR"
  fi
}
trap cleanup EXIT

info "Installing ClaspShell ($PLATFORM / $ARCH_NAME, v$VERSION)..."
mkdir -p "$BIN_DIR"

if [ "$PLATFORM" = "mac" ]; then
  command -v hdiutil >/dev/null 2>&1 || err "hdiutil is required"
  command -v ditto >/dev/null 2>&1 || err "ditto is required"

  DMG="$TMP_DIR/$ASSET"
  info "Downloading $ASSET"
  curl -fsSL "$BASE/$ASSET" -o "$DMG" || err "Download failed"

  info "Mounting disk image"
  mkdir -p "$MOUNT_DIR"
  # Mount to a dedicated private mountpoint so volume names containing spaces
  # (e.g. "ClaspOs 0.7.6") or prior mounts never break path resolution.
  hdiutil attach "$DMG" -nobrowse -noautoopen -readonly -mountpoint "$MOUNT_DIR" </dev/null >/dev/null || err "Could not mount DMG"
  MOUNTED=1

  APP=""
  for candidate in "$MOUNT_DIR"/*.app; do
    if [ -d "$candidate" ]; then
      APP="$candidate"
      break
    fi
  done
  [ -n "$APP" ] || err "No .app found in DMG"

  # Close an already-running ClaspShell instance from this install dir before replacing it.
  pkill -f "$INSTALL_DIR/ClaspShell.app/Contents/MacOS/" >/dev/null 2>&1 || true

  rm -rf "$INSTALL_DIR/ClaspShell.app.new"
  ditto "$APP" "$INSTALL_DIR/ClaspShell.app.new" || err "Failed to copy application bundle"
  rm -rf "$INSTALL_DIR/ClaspShell.app"
  mv "$INSTALL_DIR/ClaspShell.app.new" "$INSTALL_DIR/ClaspShell.app"

  hdiutil detach "$MOUNT_DIR" >/dev/null 2>&1 || hdiutil detach "$MOUNT_DIR" -force >/dev/null 2>&1 || true
  MOUNTED=0

  # Clear quarantine so first launch does not trigger Gatekeeper.
  xattr -dr com.apple.quarantine "$INSTALL_DIR/ClaspShell.app" 2>/dev/null || true

  # Use an 'open' wrapper rather than symlinking Contents/MacOS/ClaspOs directly,
  # because launching an Electron Mach-O binary via external symlink breaks macOS bundle lookup.
  APP_ESCAPED="$(quote_sh "$INSTALL_DIR/ClaspShell.app")"
  rm -f "$BIN_DIR/claspshell"
  cat > "$BIN_DIR/claspshell" <<EOF
#!/usr/bin/env sh
APP_PATH='$APP_ESCAPED'
if [ "\$#" -gt 0 ]; then
  exec open "\$APP_PATH" --args "\$@"
else
  exec open "\$APP_PATH"
fi
EOF
  chmod +x "$BIN_DIR/claspshell"

  ok "Installed to $INSTALL_DIR/ClaspShell.app"
  info "Launching ClaspShell..."
  open "$INSTALL_DIR/ClaspShell.app"
else
  APPIMAGE="$INSTALL_DIR/$ASSET"
  STAGE_IMAGE="$TMP_DIR/$ASSET"
  info "Downloading $ASSET"
  curl -fsSL "$BASE/$ASSET" -o "$STAGE_IMAGE" || err "Download failed"
  chmod +x "$STAGE_IMAGE"

  for old in "$INSTALL_DIR"/ClaspOs-*-linux.AppImage; do
    [ -e "$old" ] || continue
    [ "$old" = "$APPIMAGE" ] || rm -f "$old"
  done
  mv -f "$STAGE_IMAGE" "$APPIMAGE"

  APP_ESCAPED="$(quote_sh "$APPIMAGE")"
  rm -f "$BIN_DIR/claspshell"
  cat > "$BIN_DIR/claspshell" <<EOF
#!/usr/bin/env sh
APPIMAGE='$APP_ESCAPED'
has_fuse2() {
  [ -r /dev/fuse ] && [ -w /dev/fuse ] || return 1
  if command -v ldconfig >/dev/null 2>&1; then
    ldconfig -p 2>/dev/null | grep -q 'libfuse\.so\.2' && return 0
  elif [ -x /sbin/ldconfig ]; then
    /sbin/ldconfig -p 2>/dev/null | grep -q 'libfuse\.so\.2' && return 0
  fi
  for d in /lib /lib64 /usr/lib /usr/lib64 /lib/x86_64-linux-gnu /usr/lib/x86_64-linux-gnu; do
    [ -e "\$d/libfuse.so.2" ] && return 0
  done
  return 1
}
if [ -z "\${APPIMAGE_EXTRACT_AND_RUN:-}" ] && has_fuse2; then
  exec "\$APPIMAGE" "\$@"
fi
exec "\$APPIMAGE" --appimage-extract-and-run "\$@"
EOF
  chmod +x "$BIN_DIR/claspshell"

  ok "Installed to $APPIMAGE"
  info "Launching ClaspShell..."
  ( "$BIN_DIR/claspshell" </dev/null >/dev/null 2>&1 & )
fi

case ":$PATH:" in
  *":$BIN_DIR:"*)
    ok "Done. Run 'claspshell' anywhere."
    ;;
  *)
    ok "Done. Add $BIN_DIR to your PATH to run 'claspshell' anywhere:"
    printf '  export PATH="%s:$PATH"\n' "$BIN_DIR"
    ;;
esac
