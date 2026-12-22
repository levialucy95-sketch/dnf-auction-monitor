-- 질문: 하루 동안 골드가 가장 많이 오간 품목은 무엇인가?
-- 기준: 24시간 모두 수집된 12월 1일만 사용한다.
-- 결과: 닳아버린 순례의 증표가 약 211억 골드로 가장 많다. 거래 건수는 피로 회복의 영약이 16,456건으로 가장 많다.

SELECT
    item_name,
    COUNT(*)                          AS trades,      -- 거래 건수
    SUM(count)                        AS quantity,    -- 팔린 수량
    SUM(price)                        AS total_gold,  -- 거래액
    ROUND(SUM(price) * 1.0 / SUM(count)) AS avg_price -- 수량을 반영한 개당 평균가
FROM sales
WHERE sold_date >= '2026-12-01'
  AND sold_date <  '2026-12-02'
GROUP BY item_name
ORDER BY total_gold DESC;
