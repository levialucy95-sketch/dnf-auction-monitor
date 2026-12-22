-- 질문: 12월 18일 20:00 던파 페스티벌 발표 전후 24시간 동안 증폭권 가격은 몇 % 변했나?
-- 기준: 무색 큐브 조각과 증폭 보호권은 대조군이다. 이 둘도 같이 내렸다면 시장 전체의 하락일 수 있다.
-- 결과: 증폭권 4종은 14.6~30.2% 내렸고, 대조군의 변동은 2% 이내였다. +7 증폭권이 가장 크게 내렸다.

WITH labeled AS (
    -- 1단계: 거래마다 '발표 전'인지 '발표 후'인지 이름표를 붙인다
    SELECT
        item_name,
        price,
        count,
        CASE WHEN sold_date < '2026-12-18 20:00:00' THEN 'before' ELSE 'after' END AS period
    FROM sales
    WHERE sold_date >= '2026-12-17 20:00:00'
      AND sold_date <  '2026-12-19 20:00:00'
      AND item_name IN (
          '+7 장비 증폭권[골고라이언]',
          '+10 장비 증폭권[골고라이언]',
          '+11 장비 증폭권[골고라이언]',
          '+12 장비 증폭권[골고라이언]',
          '증폭 보호권',
          '무색 큐브 조각'
      )
),
summary AS (
    -- 2단계: 이름표별로 따로 더해서 한 줄에 나란히 놓는다 (엑셀의 SUMIF, COUNTIF와 같다)
    SELECT
        item_name,
        SUM(CASE WHEN period = 'before' THEN price END) * 1.0
            / SUM(CASE WHEN period = 'before' THEN count END) AS before_price,
        SUM(CASE WHEN period = 'after' THEN price END) * 1.0
            / SUM(CASE WHEN period = 'after' THEN count END) AS after_price,
        COUNT(CASE WHEN period = 'before' THEN 1 END) AS before_trades,
        COUNT(CASE WHEN period = 'after' THEN 1 END) AS after_trades
    FROM labeled
    GROUP BY item_name
)
-- 3단계: 변동률을 계산한다
SELECT
    item_name,
    ROUND(before_price, 1) AS before_price,
    ROUND(after_price, 1) AS after_price,
    before_trades,
    after_trades,
    ROUND((after_price - before_price) / before_price * 100, 1) AS change_pct
FROM summary
ORDER BY change_pct;
