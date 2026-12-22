-- 연습: PC방 토큰 교환권은 12월 1일부터 5일까지 날짜별로 몇 건, 몇 개가 팔렸나?
--
-- 결과 모양 (5행):
--   day         trades  quantity
--   2026-12-01  ...     ...
--
-- 힌트: sold_date는 '2026-12-01 13:05:22' 모양의 글자다.
--       DATE(sold_date) 를 쓰면 날짜만 남는다.
--
-- ____ 두 곳을 채워 보세요.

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
