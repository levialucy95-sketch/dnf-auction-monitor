-- 질문: PC방 토큰은 매물이 늘어난 날에도 가격이 올랐나?
-- 방법: 가격은 sales(거래), 매물은 snapshots(매물 기록)에 있어 날짜별로 집계한 뒤 이어 붙인다.
-- 결과: 그렇다. 12월 4일과 5일에는 매물과 가격이 함께 늘어, 공급 감소만으로는 상승을 설명하기 어렵다.
-- 주의: 12월 3일은 04:59부터 약 24시간 동안 수집이 비어 있다.

WITH daily_sales AS (
    SELECT
        DATE(sold_date) AS day,
        ROUND(SUM(price) * 1.0 / SUM(count)) AS avg_price
    FROM sales
    WHERE item_name = 'PC방 토큰 교환권'
    GROUP BY day
),
daily_stock AS (
    SELECT
        DATE(collected_at) AS day,
        ROUND(AVG(total_qty)) AS avg_stock   -- 매물 수량(total_qty 열)의 평균
    FROM snapshots
    WHERE item_name = 'PC방 토큰 교환권'
    GROUP BY day
)
SELECT
    s.day,
    s.avg_price,
    t.avg_stock
FROM daily_sales AS s
JOIN daily_stock AS t
  ON s.day=t.day                         -- 두 표의 날짜가 같은 것끼리
WHERE s.day BETWEEN '2026-12-01' AND '2026-12-05'
ORDER BY s.day;
