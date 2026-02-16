#!/bin/bash
set -euo pipefail

# Only run in remote (Claude Code on the web) environments
if [ "${CLAUDE_CODE_REMOTE:-}" != "true" ]; then
  exit 0
fi

# Install Linux system dependencies for Zed compilation
apt-get update -qq
apt-get install -y -qq \
  gcc g++ libasound2-dev libfontconfig-dev libwayland-dev \
  libx11-xcb-dev libxkbcommon-x11-dev libssl-dev libzstd-dev \
  libvulkan1 libgit2-dev make cmake clang jq gettext-base \
  elfutils libsqlite3-dev musl-tools musl-dev build-essential \
  mold libstdc++-14-dev 2>&1 | tail -5

# Ensure the Rust toolchain specified by the project is installed
if command -v rustup &> /dev/null; then
  rustup show active-toolchain &> /dev/null || rustup install "$(grep -oP 'channel\s*=\s*"\K[^"]+' "$CLAUDE_PROJECT_DIR/rust-toolchain.toml")"
fi
