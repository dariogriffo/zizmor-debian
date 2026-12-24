#!/bin/sh
# Generate zizmor's shell completions into a package root.
#
# Usage: gen-completions.sh <zizmor-binary> <package-root>
#
# Used by build_debian.sh (Docker path) and debian/rules (source path), so the
# two packages ship identical completions. They come from clap
# (zizmor --completions <shell>).
set -eu

BIN=$1
ROOT=$2

BASH_DIR="$ROOT/usr/share/bash-completion/completions"
ZSH_DIR="$ROOT/usr/share/zsh/vendor-completions"
FISH_DIR="$ROOT/usr/share/fish/vendor_completions.d"
mkdir -p "$BASH_DIR" "$ZSH_DIR" "$FISH_DIR"

# Run with an empty environment: zizmor reads GH_TOKEN / GITHUB_TOKEN /
# ZIZMOR_* variables as flags, and clap refuses --completions next to any of
# them (GitHub Actions always sets GITHUB_TOKEN).
# Write to files, never to a pipe that may close early: clap panics on EPIPE.
env -i "$BIN" --completions bash > "$BASH_DIR/zizmor"
env -i "$BIN" --completions zsh > "$ZSH_DIR/_zizmor"
env -i "$BIN" --completions fish > "$FISH_DIR/zizmor.fish"

# Fail loudly if the output format changes or a shell goes missing.
grep -q 'complete .* zizmor$' "$BASH_DIR/zizmor"
grep -q '^#compdef zizmor$' "$ZSH_DIR/_zizmor"
grep -q '^complete -c zizmor ' "$FISH_DIR/zizmor.fish"

chmod 644 "$BASH_DIR/zizmor" "$ZSH_DIR/_zizmor" "$FISH_DIR/zizmor.fish"
