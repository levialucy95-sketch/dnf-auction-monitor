"""SQL 파일을 수집 데이터에 실행한다.  예: python run_sql.py sql/01_item_summary.sql

data/ 의 CSV를 메모리 SQLite에 sales, snapshots 테이블로 올린다.
"""
import csv
import sqlite3
import sys
import unicodedata
from pathlib import Path

ROOT = Path(__file__).parent
TEXT_COLUMNS = {"sold_date", "collected_at", "item_id", "item_name"}


def load_table(db, name):
    created = False
    for path in sorted((ROOT / "data" / name).glob("*.csv")):
        with path.open(encoding="utf-8", newline="") as f:
            reader = csv.reader(f)
            header = next(reader)
            if not created:
                cols = ", ".join(f"{c} {'TEXT' if c in TEXT_COLUMNS else 'INTEGER'}" for c in header)
                db.execute(f"CREATE TABLE {name} ({cols})")
                created = True
            marks = ", ".join("?" * len(header))
            # 매물이 없을 때의 빈 값은 NULL로 넣어야 집계에서 제외된다
            db.executemany(f"INSERT INTO {name} VALUES ({marks})", ([v or None for v in r] for r in reader))


def show(value):
    if value is None:
        return "NULL"
    return f"{value:,}" if isinstance(value, (int, float)) else str(value)


def width(text):
    # 한글은 터미널에서 두 칸을 차지한다
    return sum(2 if unicodedata.east_asian_width(c) in "WF" else 1 for c in text)


def main():
    sys.stdout.reconfigure(encoding="utf-8")
    if len(sys.argv) != 2:
        sys.exit("사용법: python run_sql.py <SQL 파일>")
    query = Path(sys.argv[1]).read_text(encoding="utf-8-sig")
    db = sqlite3.connect(":memory:")
    load_table(db, "sales")
    load_table(db, "snapshots")
    try:
        cursor = db.execute(query)
    except sqlite3.Error as e:
        sys.exit(f"SQL 오류: {e}")
    if cursor.description is None:
        sys.exit("실행할 SELECT 문이 없습니다")
    rows = [[c[0] for c in cursor.description]] + [[show(v) for v in r] for r in cursor]
    widths = [max(width(r[i]) for r in rows) for i in range(len(rows[0]))]
    for r in rows:
        print("  ".join(v + " " * (w - width(v)) for v, w in zip(r, widths)).rstrip())
    print(f"({len(rows) - 1}행)")


if __name__ == "__main__":
    main()
