#!/usr/bin/env bash
set -euo pipefail
# Thin wrapper — delegates to selective Python downloader
pip3 install --quiet gdown
python3 scripts/download-dataset.py \
    "1wGiEnu4OkWrjPxfx5ZTROnU37-5UDoPM" \
    "Telecom" \
    "" \
    2020_04_11 2020_05_22 2020_05_23 2020_05_24 2020_05_25
