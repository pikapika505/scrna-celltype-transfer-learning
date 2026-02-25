#!/usr/bin/env bash
set -euo pipefail

CONFIG=${1:-configs/pbmc_transfer.yaml}

python -m src.train --config "$CONFIG"
python -m src.eval  --config "$CONFIG"

