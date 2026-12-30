#!/usr/bin/env bash
# Opisto Product API – cURL example
# Usage: PILOTERR_API_KEY=your-key ./product.sh
set -euo pipefail

curl -sS --fail-with-body -G "https://api.piloterr.com/v2/opisto/product" \
  -H "x-api-key: ${PILOTERR_API_KEY}" \
  --data-urlencode query=https://www.opisto.fr/fr/auto/fiche-produit/63617143/alternateur-renault-clio-4-2018
