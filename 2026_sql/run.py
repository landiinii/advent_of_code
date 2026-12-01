import re
import sys
from pathlib import Path
import duckdb

BASE = Path(__file__).parent


def run(day_dir: Path, sql_file: str, input_file: str):
    lines = (day_dir / input_file).read_text().splitlines()
    con = duckdb.connect()
    con.execute(
        "CREATE TABLE input AS SELECT i AS line_num, l[i] AS line "
        "FROM (SELECT $1::VARCHAR[] AS l), generate_series(1, len($1::VARCHAR[])) t(i)",
        [lines],
    )
    rows = con.execute((day_dir / sql_file).read_text()).fetchall()
    return rows[0][0] if len(rows) == 1 and len(rows[0]) == 1 else rows


def parse_expected(sql_path: Path) -> str | None:
    m = re.match(r"^[ \t]*--[ \t]*expected:[ \t]*(\S[^\n]*)", sql_path.read_text(), re.IGNORECASE)
    return m.group(1).strip() if m else None


if len(sys.argv) < 2 or not sys.argv[1].isdigit():
    sys.exit("Usage: uv run run.py <day_number> [--test]")

day_dir = BASE / f"Day{int(sys.argv[1])}"
is_test = "--test" in sys.argv

for part in (1, 2):
    sql_file = f"part{part}.sql"
    if is_test:
        expected = parse_expected(day_dir / sql_file)
        if expected is None:
            continue
        got = run(day_dir, sql_file, "test.txt")
        assert str(got) == expected, f"Part {part}: got {got}, expected {expected}"
        print(f"PASS Part {part}: {got}")
    else:
        print(f"Part {part}:", run(day_dir, sql_file, "input.txt"))
