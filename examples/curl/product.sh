#!/usr/bin/env bash
# Opisto Product API – cURL example
# Usage: PILOTERR_API_KEY=your-key ./product.sh
set -euo pipefail

curl -sS --fail-with-body -G "https://api.piloterr.com/v2/opisto/product" \
  -H "x-api-key: ${PILOTERR_API_KEY}" \
  --data-urlencode query=https://www.opisto.com/es/auto/ficha-del-producto/132838597/alternador-mercedes-benz-clase-c
