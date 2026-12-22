-- 연습 4: 적아 울라드 카드와 태초 소울의 가격은 전날보다 몇 % 변했나?
--
-- 결과 모양 (10행): 품목 2개 x 날짜 5개. 품목마다 첫날은 전날이 없어서 NULL이다.
--   item_name         day         avg_price  prev_price  change_pct
--   적아 울라드 카드  2026-12-01  ...        NULL        NULL
--   적아 울라드 카드  2026-12-02  ...        ...         ...
--
-- ____ 두 곳을 채워 보세요.

WITH daily AS (
    SELECT
        item_name,
        DATE(sold_date) AS day,
        ROUND(SUM(price) * 1.0 / SUM(count)) AS avg_price
    FROM sales
    WHERE item_name IN ('적아 울라드 카드', '태초 소울 결정')
      AND sold_date >= '2026-12-01'
      AND sold_date <  '2026-12-06'
    GROUP BY item_name, day
),
with_prev AS (
    SELECT
        item_name,
        day,
        avg_price,
        LAG(avg_price) OVER (PARTITION BY item_name ORDER BY day) AS prev_price
    FROM daily
)
SELECT
    item_name,
    day,
    avg_price,
    prev_price,
    ROUND((avg_price - prev_price) / prev_price * 100, 1) AS change_pct
FROM with_prev
ORDER BY item_name, day;
