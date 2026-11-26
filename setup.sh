#!/bin/sh

# Set up local linters and the Git hook for development.

set -e
cd "$(dirname "$0")"


# Environment manager.
export UV_TOOL_DIR="$PWD/.venv/tools"
export UV_TOOL_BIN_DIR="$PWD/.venv/bin"
cat >.envrc <<EOF
export UV_TOOL_DIR='$UV_TOOL_DIR'
export UV_TOOL_BIN_DIR='$UV_TOOL_BIN_DIR'
PATH_add "\$UV_TOOL_BIN_DIR"
EOF


# Nu Html Checker. Needs Java.
jar="$PWD/.venv/vnu.jar"
mkdir -p "$UV_TOOL_BIN_DIR"
curl -fLo "$jar" https://github.com/validator/validator/releases/latest/download/vnu.jar
printf '#!/bin/sh\nexec java -jar "%s" "$@"\n' "$jar" >"$UV_TOOL_BIN_DIR/vnu"
chmod +x "$UV_TOOL_BIN_DIR/vnu"


# Static Biome linter and formatter.
url='https://github.com/biomejs/biome/releases/latest/download/biome-linux-x64-musl'
curl -fLo "$UV_TOOL_BIN_DIR/biome" "$url"
chmod +x "$UV_TOOL_BIN_DIR/biome"


# Linters and Git hook.
uv tool install prek
"$UV_TOOL_BIN_DIR/prek" install
