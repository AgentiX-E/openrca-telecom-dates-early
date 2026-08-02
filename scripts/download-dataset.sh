#!/usr/bin/env bash
set -euo pipefail

# ──────────────────────────────────────────────────────
# OpenRCA Dataset Download Script
# Repo: openrca-telecom-dates-early
# System: Telecom | Slice: dates-early
# Dates: 2020_04_11, 2020_05_22, 2020_05_23, 2020_05_24, 2020_05_25
# Raw: ~16 GB | Compressed: ~8 GB
# ──────────────────────────────────────────────────────

GOOGLE_DRIVE_FOLDER="1wGiEnu4OkWrjPxfx5ZTROnU37-5UDoPM"
DATASET_ROOT="dataset"

echo "📥 Downloading OpenRCA dataset from Google Drive..."
echo "   Folder ID: ${GOOGLE_DRIVE_FOLDER}"
echo "   Target: Telecom — dates-early (2020_04_11, 2020_05_22, 2020_05_23, 2020_05_24, 2020_05_25)"

# Install gdown if missing
pip3 install --quiet gdown

# Download entire OpenRCA dataset (68 GB total, filtered after)
gdown --folder "${GOOGLE_DRIVE_FOLDER}" --no-cookies \
      -O "${DATASET_ROOT}/" \
      --continue

echo ""
echo "📂 Filtering to keep only target dates..."
python3 scripts/filter-dates.py

# Report size
echo ""
echo "📊 Dataset size after filtering:"
du -sh "${DATASET_ROOT}/" 2>/dev/null || true

echo ""
echo "✅ Download + filter complete for telecom-early"
