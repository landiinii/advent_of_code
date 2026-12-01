#!/bin/bash

if [ $# -ne 1 ] || ! [[ "$1" =~ ^[0-9]+$ ]] || [ "$((10#$1))" -le 0 ]; then
    echo "Usage: $0 <day_number>" >&2
    exit 1
fi

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
day=$((10#$1))
day_dir="$SCRIPT_DIR/Day$day"

mkdir -p "$day_dir/src"
if [ ! -f "$day_dir/test.txt" ]; then touch "$day_dir/test.txt"; fi
if [ ! -f "$day_dir/input.txt" ]; then touch "$day_dir/input.txt"; fi
if [ ! -f "$day_dir/Cargo.toml" ]; then
    sed "s/^name = \"day\"/name = \"day$day\"/" "$SCRIPT_DIR/template/Cargo.toml" > "$day_dir/Cargo.toml"
fi
if [ ! -f "$day_dir/src/main.rs" ]; then cp "$SCRIPT_DIR/template/src/main.rs" "$day_dir/src/main.rs"; fi
