#!/bin/sh
# Adds the Weather Widget repository to Ubuntu and installs the widget. Read it before you run it:
#   curl -fsSLO https://guralvetal.github.io/weather-widget-apt/install.sh
#   less install.sh
#   sudo sh install.sh
# Running it again does no harm. With --repository-only, installs no packages.
set -eu
url=https://guralvetal.github.io/weather-widget-apt
fingerprint=D62B9308473CCDBA5B282FEFF692B3C2880F9779
keyring=/usr/share/keyrings/weather-widget-archive-keyring.asc
sources=/etc/apt/sources.list.d/weather-widget.sources
fail() { echo "$*" >&2; exit 1; }

main() {
  [ "$(id -u)" = 0 ] || fail "Run it as: sudo sh install.sh"
  architecture=$(dpkg --print-architecture)
  case $architecture in amd64 | arm64) ;; *) fail "There are no packages for $architecture." ;; esac
  for tool in curl gpg; do
    command -v $tool >/dev/null || fail "First install $tool: sudo apt install curl gpg"
  done
  draft=$(mktemp -d)
  trap 'rm -rf "$draft"' EXIT

  curl -fsSL "$url/weather-widget-archive-keyring.asc" -o "$draft/key" || fail "The repository is not available: $url"
  # The one key this script was made for, and nothing besides it.
  found=$(GNUPGHOME=$draft gpg --show-keys --with-colons "$draft/key" 2>/dev/null | awk -F: '/^pub:/ { p = 1 } /^fpr:/ && p { print $10; p = 0 }')
  [ "$found" = "$fingerprint" ] || fail "The key of the repository is not the expected one. Nothing was changed."

  cat > "$draft/sources" <<SOURCES
Types: deb
URIs: $url/
Suites: stable
Components: main
Architectures: amd64 arm64
Signed-By: $keyring
SOURCES
  install -m 644 "$draft/key" "$keyring"
  install -m 644 "$draft/sources" "$sources"
  apt-get update
  [ "${1:-}" = --repository-only ] || apt-get install -y weather-widget weather-widget-archive-keyring
}

# Called last, so that a download cut short does nothing.
main "$@"
