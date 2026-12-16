#!/bin/bash
set -euo pipefail

ROOT="$(cd "$(dirname "$0")/.." && pwd)"
TOOLS="$ROOT/.tools"

case "$(uname -s)" in
  Darwin) uv_os=apple-darwin ;;
  Linux) uv_os=unknown-linux-gnu ;;
  *) echo "система $(uname -s) не поддерживается"; exit 1 ;;
esac
case "$(uname -m)" in
  arm64|aarch64) uv_arch=aarch64 ;;
  x86_64) uv_arch=x86_64 ;;
  *) echo "архитектура $(uname -m) не поддерживается"; exit 1 ;;
esac

UV=$(command -v uv || true)
if [ -z "$UV" ]; then
  UV="$TOOLS/bin/uv"
  if [ ! -x "$UV" ]; then
    echo "качаю uv"
    mkdir -p "$TOOLS/bin"
    curl -fsSL "https://github.com/astral-sh/uv/releases/latest/download/uv-$uv_arch-$uv_os.tar.gz" \
      | tar -xz -C "$TOOLS/bin" --strip-components 1
  fi
fi
"$UV" --version

if [ ! -x "$ROOT/.venv/bin/python" ]; then
  "$UV" venv --python 3.12 "$ROOT/.venv"
fi
"$UV" pip install --python "$ROOT/.venv/bin/python" -r "$ROOT/requirements.txt"
