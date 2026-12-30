#!/usr/bin/env bash
# Pararius Property API – cURL example
# Usage: PILOTERR_API_KEY=your-key ./property.sh
set -euo pipefail

curl -sS --fail-with-body -G "https://api.piloterr.com/v2/pararius/property" \
  -H "x-api-key: ${PILOTERR_API_KEY}" \
  --data-urlencode query=https://www.pararius.com/apartment-for-rent/amsterdam/fdb8d5e7/bilderdijkkade
