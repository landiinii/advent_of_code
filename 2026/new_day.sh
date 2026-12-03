#!/bin/bash

if [ $# -ne 1 ] || ! [[ "$1" =~ ^[0-9]+$ ]] || [ "$((10#$1))" -le 0 ]; then
    echo "Usage: $0 <day_number>" >&2
    exit 1
fi

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
day=$((10#$1))
day_dir="$SCRIPT_DIR/Day$day"

mkdir -p "$day_dir"
if [ ! -f "$day_dir/test.txt" ]; then touch "$day_dir/test.txt"; fi
if [ ! -f "$day_dir/input.txt" ]; then touch "$day_dir/input.txt"; fi
if [ ! -f "$day_dir/part1.sql" ]; then
    cat <<'EOF' > "$day_dir/part1.sql"
-- expected: 0
-- Table available: input(line_num BIGINT, line VARCHAR)

SELECT 0;
EOF
fi
if [ ! -f "$day_dir/part2.sql" ]; then
    cat <<'EOF' > "$day_dir/part2.sql"
-- expected:
-- Table available: input(line_num BIGINT, line VARCHAR)

SELECT 0;
EOF
fi
