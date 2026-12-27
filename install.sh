#!/usr/bin/env bash
set -euo pipefail

REPO_RAW="https://raw.githubusercontent.com/Irmb7108/irdl/main/irdl"
BIN_DIR="${HOME}/.local/bin"
DEST="${BIN_DIR}/irdl"

echo "Installing irdl to ${DEST}..."
mkdir -p "${BIN_DIR}"
curl -fsSL "${REPO_RAW}" -o "${DEST}"
chmod 755 "${DEST}"

if command -v fish >/dev/null 2>&1; then
  FISH_DIR="${HOME}/.config/fish/functions"
  mkdir -p "${FISH_DIR}"

  if [[ ! -f "${FISH_DIR}/irdlf.fish" ]]; then
    cat > "${FISH_DIR}/irdlf.fish" <<'EOF'
function irdlf --description "Fast download to ~/Videos/movie"
    irdl -x 16 -r 15 -t 45 -d ~/Videos/movie --notify $argv
end
EOF
  fi

  if [[ ! -f "${FISH_DIR}/irdls.fish" ]]; then
    cat > "${FISH_DIR}/irdls.fish" <<'EOF'
function irdls --description "Download series episodes into ~/Videos/movie/<Series>/Season XX"
    irdl -x 16 -r 15 -t 45 -j 2 -d ~/Videos/movie --series --notify $argv
end
EOF
  fi
fi

echo "OK: irdl installed! Run: irdl --version"
