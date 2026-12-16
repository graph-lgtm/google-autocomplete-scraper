#!/usr/bin/env bash
# Run the Google Autocomplete Scraper: A-Z, Questions ($0.10/1k) Actor and download the dataset as CSV in one request.
# Needs APIFY_TOKEN in the environment. run-sync waits up to 5 minutes; for longer runs start the
# Actor with POST /v2/acts/graphphd~google-autocomplete-scraper/runs and fetch the dataset when it finishes.
set -euo pipefail
cd "$(dirname "$0")/.."
curl -sS -X POST \
  "https://api.apify.com/v2/acts/graphphd~google-autocomplete-scraper/run-sync-get-dataset-items?format=csv" \
  -H "Authorization: Bearer $APIFY_TOKEN" \
  -H "Content-Type: application/json" \
  --data @input.example.json \
  -o results.csv
echo "saved results.csv ($(wc -l < results.csv) lines)"
