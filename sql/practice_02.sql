-- 연습 2: PC방 토큰과 태초 소울의 거래 건수는 토요일끼리(11/28, 12/5) 비교하면 어떻게 변했나?
-- 수집 시간이 달라서, 두 날 모두 수집된 시간대만 비교한다.
--
-- 결과 모양 (4행): 품목 2개 x 날짜 2개
--   item_name         day         trades
--   PC방 토큰 교환권  2026-11-28  ...
--
-- ____ 두 곳을 채워 보세요.

SELECT
    item_name,
    DATE(sold_date) AS day,
    COUNT(*)        AS trades
FROM sales
WHERE item_name IN ('PC방 토큰 교환권', '태초 소울 결정')
  AND DATE(sold_date) IN ('2026-11-28', '2026-12-05')
  AND (
       (TIME(sold_date) >= '05:20' AND TIME(sold_date) < '06:10')
    OR (TIME(sold_date) >= '11:50' AND TIME(sold_date) < '12:40')
    OR (TIME(sold_date) >= '20:00' AND TIME(sold_date) < '20:50')
  )
GROUP BY item_name, day
ORDER BY item_name, day;
