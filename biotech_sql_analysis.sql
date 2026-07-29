Biotech SQL Q&A;

--  Total questions: 30 | Answered: 21 | Missing answer in PDF: 9
Table me total kitne deals hain?
SELECT
COUNT(deal_id)
FROM
biotech.deal;

-- Har deal_type ke kitne deals hue hain? Result ko count ke descending order me dikhaiye.
SELECT
deal_type,
COUNT(deal_id) AS total_deal
FROM
biotech.deal
GROUP BY
deal_type
ORDER BY
total_deal DESC;

-- value_usd_bn ke basis par Top 5 sabse bade deals dikhaiye.
SELECT
*
FROM
biotech.deal
ORDER BY
value_usd_bn DESC
LIMIT 5;

--  Har year ka total funding (SUM) aur average funding (AVG) nikaliye.
SELECT
year,
SUM(value_usd_bn),
AVG(value_usd_bn)
FROM
biotech.deal
GROUP BY
year;

--  Sirf is_megadeal = 1 wale deals ki details dikhaiye aur descending sort kijiye.
SELECT
*
FROM
biotech.deal
WHERE
is_megadeal = 1
ORDER BY
value_usd_bn DESC;

-- Kaun se acquirer_or_investors ne ek se zyada deals ki hain?
SELECT
acquirer_or_investors,
COUNT(deal_id) AS total_deal
FROM
biotech.deal
GROUP BY
acquirer_or_investors
HAVING
total_deal > 1;

--  Har deal_type ke liye sabse bada deal amount dikhaiye.
SELECT
deal_type,
MAX(value_usd_bn)
FROM
biotech.deal
GROUP BY
deal_type;

-- ROW_NUMBER() se har year ka sabse bada deal identify kijiye.
WITH cte AS (
SELECT
*,
ROW_NUMBER() OVER (PARTITION BY year ORDER BY value_usd_bn DESC) AS rn
FROM
biotech.deal
)
SELECT * FROM
cte
WHERE
rn = 1;

-- RANK() se har deal_type ke andar deals ko rank dijiye.
SELECT
deal_id,
deal_type,
value_usd_bn,
RANK() OVER (PARTITION BY deal_type ORDER BY value_usd_bn DESC) AS rank_in_deal_type
FROM
biotech.deal;

-- Overall average funding se zyada value wale deals dikhaiye.
SELECT
*
FROM
biotech.deal
WHERE
value_usd_bn > (
SELECT
AVG(value_usd_bn)
FROM
biotech.deal
);

-- Har year ke top funded investor ka naam aur total funding dikhaiye.
WITH cte AS (
SELECT
acquirer_or_investors,
year,
SUM(value_usd_bn) AS total_funding,
ROW_NUMBER() OVER (PARTITION BY year ORDER BY SUM(value_usd_bn) DESC) AS rn
FROM
biotech.deal
GROUP BY
acquirer_or_investors, year
)
SELECT
*
FROM
cte
WHERE
rn = 1;

-- LAG() se previous deal funding aur difference nikaliye.
WITH cte AS (
SELECT
deal_id,
value_usd_bn,
LAG(value_usd_bn) OVER (ORDER BY deal_id) AS prev
FROM
biotech.deal
)
SELECT
*,
value_usd_bn - prev AS diff
FROM
cte;

-- Apne hi deal_type ke average se zyada funding wale deals dikhaiye.
SELECT
*
FROM
biotech.deal d1
WHERE
value_usd_bn > (
SELECT
AVG(value_usd_bn)
FROM
biotech.deal d2
WHERE
d1.deal_type = d2.deal_type
);

-- NTILE(5) ya PERCENT_RANK() se Top 20% deals identify kijiye.
WITH cte AS (
SELECT
*,
NTILE(5) OVER (ORDER BY value_usd_bn DESC) AS grp
FROM
biotech.deal
)
SELECT
*
FROM
cte
WHERE
grp = 1;

-- Har year ka second highest funding deal dikhaiye.
WITH cte AS (
SELECT
year,
deal_id,
value_usd_bn,
RANK() OVER (PARTITION BY year ORDER BY value_usd_bn DESC) AS rnk
FROM
biotech.deal
)
SELECT
*
FROM
cte
WHERE
rnk = 2;

-- Har deal_type ke highest funding deal ki complete details dikhaiye.
WITH cte AS (
SELECT
*,
DENSE_RANK() OVER (PARTITION BY deal_type ORDER BY value_usd_bn DESC) AS rnk
FROM
biotech.deal
)
SELECT
*
FROM
cte
WHERE
rnk = 1;

-- Har investor ki total funding aur total deals dikhaiye.
SELECT
acquirer_or_investors,
SUM(value_usd_bn) AS total_funding,
COUNT(deal_id) AS total_deals
FROM
biotech.deal
GROUP BY
acquirer_or_investors;

-- Year-wise Mega Deals ki total funding nikaliye.
SELECT
year,
SUM(value_usd_bn) AS total_funding
FROM
biotech.deal
WHERE
is_megadeal = 1
GROUP BY
year;

-- Kis year me sabse zyada total funding hui?
SELECT
year,
SUM(value_usd_bn) AS total_funding
FROM
biotech.deal
GROUP BY
year
ORDER BY
total_funding DESC
LIMIT 1;

-- Top 5 investors by total funding dikhaiye.
SELECT
acquirer_or_investors,
SUM(value_usd_bn) AS total_funding
FROM
biotech.deal
GROUP BY
acquirer_or_investors
ORDER BY
total_funding DESC
LIMIT 5;

-- Har year ke Top 3 funding deals dikhaiye.
WITH cte AS (
SELECT
year,
deal_id,
value_usd_bn,
RANK() OVER (PARTITION BY year ORDER BY value_usd_bn DESC) AS rnk
FROM
biotech.deal
)
SELECT
*
FROM
cte
WHERE
rnk BETWEEN 1 AND 3;
