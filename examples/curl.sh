#!/usr/bin/env bash
# NSF Research Grants - curl examples
# Replace YOUR_TOKEN with an Apify API token (https://console.apify.com/account/integrations).

set -euo pipefail

ACTOR="Turboextract~nsf-research-grants"
TOKEN="${APIFY_TOKEN:-YOUR_TOKEN}"

# 1. SBIR awards in the last 90 days (start a run)
curl -sS -X POST "https://api.apify.com/v2/acts/${ACTOR}/runs?token=${TOKEN}" \n  -H "Content-Type: application/json" \n  -d '{
    "awardedWithinDays": 90,
    "programs": [
      "SBIR"
    ],
    "maxResults": 200
  }'

# 2. Battery research awards this year (start a run)
curl -sS -X POST "https://api.apify.com/v2/acts/${ACTOR}/runs?token=${TOKEN}" \n  -H "Content-Type: application/json" \n  -d '{
    "awardedWithinDays": 365,
    "keywords": [
      "battery",
      "energy storage"
    ],
    "maxResults": 200
  }'

# 3. Engineering awards in Texas over USD 500,000 (wait and get the dataset items in one call)
curl -sS -X POST "https://api.apify.com/v2/acts/${ACTOR}/run-sync-get-dataset-items?token=${TOKEN}" \n  -H "Content-Type: application/json" \n  -d '{
    "awardedWithinDays": 365,
    "states": [
      "TX"
    ],
    "directorates": [
      "ENG"
    ],
    "minAmount": 500000,
    "maxResults": 100
  }'
