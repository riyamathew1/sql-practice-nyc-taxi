#!/bin/bash
# Save DuckDB notebook answers into solutions/weekNN/.
# Usage: ./setup/save_notebook.sh 01
# Rules: name the notebook "Week 01" (any title containing 01 works), and start each answer cell
# with a comment like "-- q01". Cells without that comment are ignored.
set -e
WEEK=$(printf "%02d" "$((10#${1:?Give the week number, e.g. 01}))")
REPO="$(cd "$(dirname "$0")/.." && pwd)"
OUT="$REPO/solutions/week$WEEK"; mkdir -p "$OUT"
SRC="$HOME/.duckdb/extension_data/ui/ui.db"; TMP=$(mktemp -d)
cp "$SRC" "$TMP/ui.db"; [ -f "$SRC.wal" ] && cp "$SRC.wal" "$TMP/ui.db.wal"
"$HOME/.local/bin/duckdb" -no-agent "$TMP/ui.db" -noheader -list -c "
COPY (
  WITH latest AS (
    SELECT v.json FROM notebook_versions v
    WHERE v.title ILIKE '%$WEEK%' ORDER BY v.created DESC LIMIT 1),
  cells AS (SELECT unnest(from_json(json->'cells', '[\"JSON\"]')) AS c FROM latest)
  SELECT c->>'query' AS q FROM cells
  WHERE regexp_matches(c->>'query', '^\s*--\s*q[0-9]+', 'i')
) TO '$TMP/cells.json' (FORMAT json);" >/dev/null
python3 - "$TMP/cells.json" "$OUT" <<'PY'
import json,re,sys,os
n=0
for line in open(sys.argv[1]):
    q=json.loads(line)["q"]; num=int(re.match(r"\s*--\s*q(\d+)",q,re.I).group(1))
    p=os.path.join(sys.argv[2],f"q{num:02d}.sql"); open(p,"w").write(q.rstrip()+"\n"); print("saved",p); n+=1
print(f"{n} answer(s) saved." if n else "No cells found. Check the notebook title has the week number and cells start with -- q01.")
PY
rm -rf "$TMP"
