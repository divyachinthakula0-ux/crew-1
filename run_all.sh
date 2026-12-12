#!/usr/bin/env bash
# Usage: ./run_all.sh "postgresql://user:pass@host:5432/dbname"
set -euo pipefail
for f in migrations/*.sql seeds/*.sql; do
  echo ">> $f"; psql "$1" -v ON_ERROR_STOP=1 -q -f "$f"
done
echo "All files applied cleanly."
