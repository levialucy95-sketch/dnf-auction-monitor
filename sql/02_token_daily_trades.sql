-- 질문: PC방 토큰 교환권은 12월 1일부터 5일까지 날짜별로 몇 건, 몇 개가 팔렸나?
-- 결과: 12월 3일을 빼면 하루 713~916건이 거래됐다.
-- 주의: 12월 3일은 04:59부터 약 24시간 동안 수집이 비어 98건만 잡혔다. 거래가 줄었다는 뜻이 아니다.

SELECT
    DATE(sold_date) AS day,
    COUNT(*)        AS trades,
    SUM(count)            AS quantity
FROM sales
WHERE item_name = 'PC방 토큰 교환권'
  AND sold_date >= '2026-12-01'
  AND sold_date <  '2026-12-06'
GROUP BY day
ORDER BY day;
