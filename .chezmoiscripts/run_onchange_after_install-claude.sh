#!/usr/bin/env bash

source $HOME/.config/shell/env.sh

set -e -o pipefail -u

echo Installing Claude Code...
curl --fail --location --show-error --silent https://claude.ai/install.sh | bash

# The installer ignores `CLAUDE_CONFIG_DIR` and leaves
# `$HOME/.claude/downloads` behind.

# Note that we don't use the long forms for `-f` and `-r` since macOS's `rm`
# won't accept it.
rm -rf $HOME/.claude/downloads

rmdir $HOME/.claude 2>/dev/null || true
