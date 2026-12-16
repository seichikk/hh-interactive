#!/bin/bash
set -euo pipefail

ROOT="$(cd "$(dirname "$0")/.." && pwd)"
LAKEHOUSE="${LAKEHOUSE_DIR:-$HOME/lakehouse}"
STREAMING="${STREAMING_DIR:-$HOME/streaming pipelines}"
cd "$ROOT"

if [ ! -x .venv/bin/jupyter ]; then
  echo "окружение не готово, сначала запусти bash scripts/setup.sh"
  exit 1
fi
if [ ! -f "$LAKEHOUSE/warehouse/catalog.db" ]; then
  echo "нет $LAKEHOUSE/warehouse/catalog.db: собери хранилище ДЗ № 6 или задай путь через LAKEHOUSE_DIR"
  exit 1
fi
if [ ! -f "$STREAMING/answers.csv" ]; then
  echo "нет $STREAMING/answers.csv: задай папку ДЗ № 7 через STREAMING_DIR"
  exit 1
fi

.venv/bin/jupyter nbconvert --to notebook --execute --inplace \
  --ExecutePreprocessor.timeout=600 --ExecutePreprocessor.kernel_name=python3 analysis.ipynb
