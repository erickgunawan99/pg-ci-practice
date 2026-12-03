#!/usr/bin/env bash
set -euo pipefail

if [ -z "${DATABASE_URL:-}" ] && [ -f .env ]; then
  set -a
  source .env
  set +a
fi

: "${DATABASE_URL:?DATABASE_URL is not set}"

n=$(psql "$DATABASE_URL" -Atc "
  SELECT count(*) FROM (
    SELECT game_id, player_id
    FROM fact_player_game
    GROUP BY 1,2 HAVING count(*) > 1
  ) d")

if [ "$n" -ne 0 ]; then
  echo "FAIL: $n duplicate (game_id, player_id) keys"
  exit 1
fi
echo "PASS: no duplicates"