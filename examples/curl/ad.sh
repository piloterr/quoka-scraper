#!/usr/bin/env bash
# Quoka Ad API – cURL example
# Usage: PILOTERR_API_KEY=your-key ./ad.sh
set -euo pipefail

curl -sS --fail-with-body -G "https://api.piloterr.com/v2/quoka/ad" \
  -H "x-api-key: ${PILOTERR_API_KEY}" \
  --data-urlencode query=https://www.quoka.de/anzeigen/sport-wellness/sport-fitness/fahrraeder/mountain-bikes-bmx-raeder-rennraeder/anzeige/gravelbike-scott/49fh7h091d547i8317d7g11i3e702dd2.html
