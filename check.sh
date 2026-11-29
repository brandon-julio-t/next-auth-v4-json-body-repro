#!/usr/bin/env bash
# Sends the three requests from the README to a running dev server and prints each status.
set -euo pipefail
base=${1:-http://localhost:3123}
url="$base/api/auth/signin?callbackUrl=%2F"
printf 'JSON, empty body:      '; curl -s -o /dev/null -w '%{http_code}\n' -X POST "$url" -H 'Content-Type: application/json' -H 'Content-Length: 0'
printf 'JSON, malformed body:  '; curl -s -o /dev/null -w '%{http_code}\n' -X POST "$url" -H 'Content-Type: application/json' --data '{'
printf 'Form, empty (control): '; curl -s -o /dev/null -w '%{http_code}\n' -X POST "$url" -H 'Content-Type: application/x-www-form-urlencoded' -H 'Content-Length: 0'
