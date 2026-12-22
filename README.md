# DNF Auction Monitor

네오플 Open API로 던전앤파이터 경매장 시세를 자동 수집하는 프로젝트입니다.

## 수집 방식

- GitHub Actions가 3분 간격으로 수집합니다. 실행 한 번이 약 5시간 동안 돌며 1시간마다 커밋하고, 끝나면 다음 실행을 직접 호출합니다 (`.github/workflows/collect.yml`).
- 수집 기간은 워크플로의 `LAST_DAY`(KST)까지입니다.
- 대상 아이템 24종: `items.csv`
- 시세 API는 최근 거래 100건만 주기 때문에, 짧은 간격으로 받아 새 거래만 쌓습니다.

## 데이터

| 파일 | 내용 |
|---|---|
| `data/sales/YYYY-MM-DD.csv` | 실거래 내역 (거래 시각 기준 날짜) |
| `data/snapshots/YYYY-MM-DD.csv` | 수집 시점마다 아이템별 매물 요약 (최저가, 매물 수, 총 수량 등) |

스냅샷의 `sales_gap=1`은 수집 간격 사이에 거래가 100건을 넘어 일부 거래가 누락됐을 수 있다는 뜻입니다.
`listings_truncated=1`은 매물이 400건을 넘어 `total_qty`가 일부만 집계됐다는 뜻입니다 (최저가는 정확함).

## SQL 분석

`run_sql.py`는 `data/`의 CSV를 메모리 SQLite에 `sales`, `snapshots` 테이블로 올려 SQL 파일을 실행합니다. API 키 없이 실행할 수 있습니다.

```
python run_sql.py sql/06_amplify_before_after.sql
```

| 파일 | 질문 |
|---|---|
| `sql/01_item_summary.sql` | 하루 동안 골드가 가장 많이 오간 품목은? |
| `sql/02_token_daily_trades.sql` | PC방 토큰은 날짜별로 얼마나 팔렸나? |
| `sql/03_saturday_trades.sql` | 두 토요일 사이에 거래 건수가 어떻게 변했나? |
| `sql/04_token_price_vs_stock.sql` | 토큰 매물이 늘어난 날에도 가격이 올랐나? |
| `sql/05_daily_price_change.sql` | 가격이 전날보다 몇 % 변했나? |
| `sql/06_amplify_before_after.sql` | 던파 페스티벌 발표 전후로 증폭권 가격이 어떻게 변했나? |

## 로컬 실행

```
# .env 에 NEOPLE_API_KEY=발급받은키
python collect.py              # 1회 수집
python collect.py --rounds 3 --interval 60
```

외부 라이브러리 없이 Python 표준 라이브러리만 사용합니다.
