#!/bin/bash
# Makes this checkout the tap Homebrew knows, or gives Homebrew its own copy back:
#   tap-checkout.sh use [<tap name>]
#   tap-checkout.sh restore [<tap name>]
# Homebrew bottles a formula, and writes a bottle block, only in a tap it knows, so a build needs
# this checkout to be that tap. A runner that is kept between jobs can already have the published
# tap installed, because a job installed a formula from it. "use" sets that copy aside and links
# this checkout in its place; "restore" removes the link and puts the copy back, so the next job
# on that runner finds the tap as users have it. Formulae installed from the tap stay installed.
# On a runner that never had the tap, "use" links the checkout and "restore" only removes the link.
set -euo pipefail

ACTION="${1:?usage: tap-checkout.sh use|restore [<tap name>]}"
TAP="${2:-php-io-extensions/tap}"
HERE="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
ROOT="$(cd "$HERE/.." && pwd -P)"
TAP_DIR="$(brew --repository "$TAP")"
# Outside Homebrew's Taps folder: anything in there is a tap to Homebrew, which then warns about it.
SET_ASIDE="$HOME/Library/Caches/${TAP//\//-}.published"

case "$ACTION" in
    use)
        if [ -L "$TAP_DIR" ]; then
            rm "$TAP_DIR"
        elif [ -e "$TAP_DIR" ]; then
            [ ! -e "$SET_ASIDE" ] || { echo "$SET_ASIDE is still there from a build that did not finish: move it back to $TAP_DIR or remove it" >&2; exit 1; }
            mkdir -p "$(dirname "$SET_ASIDE")"
            mv "$TAP_DIR" "$SET_ASIDE"
        fi
        mkdir -p "$(dirname "$TAP_DIR")"
        ln -s "$ROOT" "$TAP_DIR"
        ;;
    restore)
        if [ -L "$TAP_DIR" ]; then
            rm "$TAP_DIR"
        fi
        if [ -e "$SET_ASIDE" ] && [ ! -e "$TAP_DIR" ]; then
            mv "$SET_ASIDE" "$TAP_DIR"
        fi
        ;;
    *)
        echo "usage: tap-checkout.sh use|restore [<tap name>]" >&2
        exit 1
        ;;
esac
