-- 질문: 적아 울라드 카드와 태초 소울의 가격은 전날보다 몇 % 변했나?
-- 방법: LAG로 품목마다 전날 가격을 가져온다. 첫날은 전날 값이 없어 NULL이다.
-- 결과: 두 품목 모두 12월 4일에 가장 크게 내렸다 (카드 -6.0%, 태초 소울 -9.1%).
-- 주의: 12월 3일은 04:59부터 약 24시간 동안 수집이 비어, 3일과 4일의 변동률은 일부 시간대만 반영한다.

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
