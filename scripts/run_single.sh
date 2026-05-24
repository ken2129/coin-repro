#!/usr/bin/env bash
set -euo pipefail

LOGDIR="${1:-logs/single_kodim15}"
IMAGE_ID="${2:-15}"
NUM_ITERS="${3:-50000}"

python main.py \
  --logdir "$LOGDIR" \
  --image_id "$IMAGE_ID" \
  --num_iters "$NUM_ITERS"
