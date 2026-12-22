-- 질문: PC방 토큰과 태초 소울의 거래 건수는 두 토요일(11/28, 12/5) 사이에 어떻게 변했나?
-- 기준: 날마다 수집된 시간이 달라, 두 날 모두 수집된 세 시간대만 비교한다.
-- 결과: 토큰은 101건에서 107건으로 비슷했고, 태초 소울은 61건에서 104건으로 늘었다.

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
