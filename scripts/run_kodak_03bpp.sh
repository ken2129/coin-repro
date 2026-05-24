#!/usr/bin/env bash
set -euo pipefail

LOGDIR="${1:-logs/kodak_03bpp}"
NUM_ITERS="${2:-50000}"

python main.py \
  --logdir "$LOGDIR" \
  --full_dataset \
  --num_layers 10 \
  --layer_size 28 \
  --num_iters "$NUM_ITERS"
