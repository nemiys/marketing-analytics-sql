-- ============================================================
-- Project:     Marketing Analytics - Digital Advertising
-- Author:      Nemi Yossef Hai
-- Platform:    Google BigQuery
-- Dataset:     marketing_usecase (UpScale Analytics course)
-- Description: End-to-end marketing performance analysis covering
--              the full customer journey from impression to purchase.
--              Organized in two parts:
--              Part A - Campaign Performance (general overview)
--              Part B - Deep Dives (segmented analysis)
-- ============================================================


-- ============================================================
-- PART A: CAMPAIGN PERFORMANCE
-- A high-level view of the entire dataset and campaign metrics
-- ============================================================

-- -------------------------------------------------------
-- A1. Overview
-- Snapshot of the entire dataset before diving into analysis.
-- First step for any analyst: understand what you're working with.
-- -------------------------------------------------------
SELECT
    COUNT(DISTINCT c.campaign_id)    AS total_campaigns,
    COUNT(DISTINCT u.user_id)        AS total_users,
    COUNT(DISTINCT ep.impression_id) AS total_impressions,
    COUNT(DISTINCT ep.click_id)      AS total_clicks,
    COUNT(DISTINCT ep.conversion_id) AS total_conversions,
    COUNT(DISTINCT u.country)        AS total_countries,
    COUNT(DISTINCT ad.ad_format)     AS total_ad_formats
FROM      `marketing_usecase.event_performance` AS ep
JOIN      `marketing_usecase.users`             AS u  ON ep.u_id        = u.user_id
JOIN      `marketing_usecase.campaigns`         AS c  ON ep.campaign_id = c.campaign_id
JOIN      `marketing_usecase.ads`               AS ad ON ep.ad_id       = ad.ad_id;


-- -------------------------------------------------------
-- A2. Funnel Analysis
-- Tracks the full customer journey per campaign:
-- impression → click → conversion
-- Three rates are calculated to identify where users drop off.
-- -------------------------------------------------------
WITH funnel AS (
    SELECT
        c.campaign_name,
        COUNT(DISTINCT ep.impression_id) AS impressions,
        COUNT(DISTINCT ep.click_id)      AS clicks,
        COUNT(DISTINCT ep.conversion_id) AS conversions
    FROM      `marketing_usecase.event_performance` AS ep
    JOIN      `marketing_usecase.campaigns`         AS c ON ep.campaign_id = c.campaign_id
    GROUP BY  c.campaign_name
)

SELECT
    campaign_name,
    impressions,
    clicks,
    conversions,
    ROUND(SAFE_DIVIDE(clicks, impressions) * 100, 2)      AS impression_to_click_pct,
    ROUND(SAFE_DIVIDE(conversions, clicks) * 100, 2)      AS click_to_conversion_pct,
    ROUND(SAFE_DIVIDE(conversions, impressions) * 100, 2) AS overall_funnel_rate
FROM  funnel
ORDER BY overall_funnel_rate DESC;


-- -------------------------------------------------------
-- A3. Conversion Rate – Top 3 and Bottom 3 Campaigns
-- Ranks campaigns by click-to-conversion rate.
-- Uses DENSE_RANK to handle ties correctly.
-- -------------------------------------------------------
WITH campaign_stats AS (
    SELECT
        c.campaign_id,
        MAX(c.campaign_name)                 AS campaign_name,
        COUNT(DISTINCT ep.click_id)          AS total_clicks,
        COUNT(DISTINCT ep.conversion_id)     AS total_conversions,
        ROUND(SAFE_DIVIDE(
            COUNT(DISTINCT ep.conversion_id),
            COUNT(DISTINCT ep.click_id)
        ) * 100, 2)                          AS conversion_rate
    FROM      `marketing_usecase.event_performance` AS ep
    JOIN      `marketing_usecase.campaigns`         AS c ON ep.campaign_id = c.campaign_id
    GROUP BY  c.campaign_id
    HAVING    total_clicks > 0
),

ranked_stats AS (
    SELECT
        *,
        DENSE_RANK() OVER (ORDER BY conversion_rate DESC) AS top_rank,
        DENSE_RANK() OVER (ORDER BY conversion_rate ASC)  AS bottom_rank
    FROM campaign_stats
)

SELECT campaign_name, conversion_rate,
       CONCAT('Top ', CAST(top_rank AS STRING)) AS rank_label
FROM   ranked_stats
WHERE  top_rank <= 3

UNION ALL

SELECT campaign_name, conversion_rate,
       CONCAT('Bottom ', CAST(bottom_rank AS STRING)) AS rank_label
FROM   ranked_stats
WHERE  bottom_rank <= 3

ORDER BY conversion_rate DESC;


-- -------------------------------------------------------
-- A4. CPC + ROAS per Campaign
-- CPC  = Budget / Total Clicks    (cost efficiency)
-- ROAS = Revenue / Budget         (return on ad spend)
-- Together they answer: how much does a click cost,
-- and how much revenue did we get back per dollar spent?
-- -------------------------------------------------------
WITH campaign_metrics AS (
    SELECT
        ep.campaign_id,
        COUNT(DISTINCT ep.click_id)         AS total_clicks,
        ROUND(SUM(conv.purchase_amount), 2) AS total_revenue
    FROM      `marketing_usecase.event_performance` AS ep
    LEFT JOIN `marketing_usecase.conversions`       AS conv ON ep.conversion_id = conv.conversion_id
    GROUP BY  ep.campaign_id
)

SELECT
    c.campaign_name,
    c.budget                                                 AS total_spend,
    COALESCE(cm.total_revenue, 0)                            AS total_revenue,
    ROUND(SAFE_DIVIDE(c.budget, cm.total_clicks), 2)         AS cpc,
    ROUND(SAFE_DIVIDE(cm.total_revenue, c.budget), 2)        AS roas
FROM      `marketing_usecase.campaigns` AS c
LEFT JOIN campaign_metrics              AS cm ON c.campaign_id = cm.campaign_id
ORDER BY  roas DESC;


-- -------------------------------------------------------
-- A5. ROI per Campaign
-- ROI = (Revenue - Budget) / Budget * 100
-- Unlike ROAS, ROI shows whether the campaign was
-- actually profitable after subtracting the spend.
-- -------------------------------------------------------
WITH campaign_revenue AS (
    SELECT
        ep.campaign_id,
        SUM(conv.purchase_amount) AS total_revenue
    FROM      `marketing_usecase.event_performance` AS ep
    JOIN      `marketing_usecase.conversions`       AS conv ON ep.conversion_id = conv.conversion_id
    GROUP BY  ep.campaign_id
)

SELECT
    c.campaign_name,
    c.budget                     AS total_budget,
    COALESCE(r.total_revenue, 0) AS total_revenue,
    ROUND(SAFE_DIVIDE(
        (COALESCE(r.total_revenue, 0) - c.budget),
        c.budget
    ) * 100, 2)                  AS roi_percentage
FROM      `marketing_usecase.campaigns` AS c
LEFT JOIN campaign_revenue              AS r ON c.campaign_id = r.campaign_id
ORDER BY  roi_percentage DESC;


-- ============================================================
-- PART B: DEEP DIVES
-- Segmented analysis by gender, format, geography, device,
-- product, cost efficiency, and customer acquisition
-- ============================================================

-- -------------------------------------------------------
-- B1. CTR by Gender (ages 18–34)
-- Breaks down CTR per campaign by gender using a pivot.
-- Demonstrates COUNTIF-based manual pivot in BigQuery.
-- -------------------------------------------------------
SELECT
    c.campaign_name,
    ROUND(SAFE_DIVIDE(
        COUNTIF(u.gender = 'M' AND ep.click_id IS NOT NULL),
        COUNTIF(u.gender = 'M' AND ep.impression_id IS NOT NULL)
    ) * 100, 2) AS ctr_male,
    ROUND(SAFE_DIVIDE(
        COUNTIF(u.gender = 'F' AND ep.click_id IS NOT NULL),
        COUNTIF(u.gender = 'F' AND ep.impression_id IS NOT NULL)
    ) * 100, 2) AS ctr_female
FROM      `marketing_usecase.event_performance` AS ep
JOIN      `marketing_usecase.users`             AS u ON ep.u_id        = u.user_id
JOIN      `marketing_usecase.campaigns`         AS c ON ep.campaign_id = c.campaign_id
WHERE     u.age BETWEEN 18 AND 34
GROUP BY  c.campaign_name
ORDER BY  c.campaign_name ASC;


-- -------------------------------------------------------
-- B2. CTR by Ad Format × Ad Size (female users, ages 18–34)
-- Shows CTR broken down by ad format, with each ad size
-- as a separate column.
-- Two approaches shown:
--   Approach A: direct COUNTIF pivot
--   Approach B: CTE + AVG(CASE WHEN) – cleaner and more scalable
-- -------------------------------------------------------

-- Approach A: Direct COUNTIF pivot
SELECT
    ad.ad_format,
    ROUND(SAFE_DIVIDE(COUNTIF(ad.ad_size = '160x600' AND ep.click_id IS NOT NULL) * 100.0,
                      COUNTIF(ad.ad_size = '160x600' AND ep.impression_id IS NOT NULL)), 2) AS ctr_160x600,
    ROUND(SAFE_DIVIDE(COUNTIF(ad.ad_size = '300x250' AND ep.click_id IS NOT NULL) * 100.0,
                      COUNTIF(ad.ad_size = '300x250' AND ep.impression_id IS NOT NULL)), 2) AS ctr_300x250,
    ROUND(SAFE_DIVIDE(COUNTIF(ad.ad_size = '320x50'  AND ep.click_id IS NOT NULL) * 100.0,
                      COUNTIF(ad.ad_size = '320x50'  AND ep.impression_id IS NOT NULL)), 2) AS ctr_320x50,
    ROUND(SAFE_DIVIDE(COUNTIF(ad.ad_size = '728x90'  AND ep.click_id IS NOT NULL) * 100.0,
                      COUNTIF(ad.ad_size = '728x90'  AND ep.impression_id IS NOT NULL)), 2) AS ctr_728x90
FROM      `marketing_usecase.event_performance` AS ep
JOIN      `marketing_usecase.users`             AS u  ON ep.u_id  = u.user_id
JOIN      `marketing_usecase.campaigns`         AS c  ON ep.campaign_id = c.campaign_id
JOIN      `marketing_usecase.ads`               AS ad ON ad.ad_id = ep.ad_id
WHERE     u.gender = 'F'
  AND     u.age BETWEEN 18 AND 34
GROUP BY  ad.ad_format
ORDER BY  ad.ad_format;

-- Approach B: CTE + AVG(CASE WHEN) – cleaner and more scalable
WITH base_events AS (
    SELECT
        ad.ad_format,
        ad.ad_size,
        CASE WHEN ep.click_id IS NOT NULL THEN 1 ELSE 0 END AS is_click
    FROM      `marketing_usecase.event_performance` AS ep
    JOIN      `marketing_usecase.users`             AS u  ON ep.u_id  = u.user_id
    JOIN      `marketing_usecase.ads`               AS ad ON ad.ad_id = ep.ad_id
    WHERE     u.gender = 'F'
      AND     u.age BETWEEN 18 AND 34
)

SELECT
    ad_format,
    ROUND(AVG(CASE WHEN ad_size = '160x600' THEN is_click END) * 100, 2) AS ctr_160x600,
    ROUND(AVG(CASE WHEN ad_size = '300x250' THEN is_click END) * 100, 2) AS ctr_300x250,
    ROUND(AVG(CASE WHEN ad_size = '320x50'  THEN is_click END) * 100, 2) AS ctr_320x50,
    ROUND(AVG(CASE WHEN ad_size = '728x90'  THEN is_click END) * 100, 2) AS ctr_728x90
FROM  base_events
GROUP BY ad_format
ORDER BY ad_format;


-- -------------------------------------------------------
-- B3. Country Analysis – Conversion Rate + CLV
-- Combines two geographic analyses into one section:
--   (1) Top 5 countries by conversion rate
--   (2) Top 5 countries by average Customer Lifetime Value
-- Demonstrates two-level aggregation: user → country
-- -------------------------------------------------------

-- Part 1: Top 5 countries by conversion rate
WITH country_stats AS (
    SELECT
        u.country,
        COUNT(DISTINCT ep.click_id)      AS total_clicks,
        COUNT(DISTINCT ep.conversion_id) AS total_conversions,
        ROUND(SAFE_DIVIDE(
            COUNT(DISTINCT ep.conversion_id),
            COUNT(DISTINCT ep.click_id)
        ) * 100, 2)                      AS conversion_rate
    FROM      `marketing_usecase.event_performance` AS ep
    JOIN      `marketing_usecase.users`             AS u ON ep.u_id = u.user_id
    GROUP BY  u.country
)

SELECT   country, total_clicks, total_conversions, conversion_rate
FROM     country_stats
ORDER BY conversion_rate DESC
LIMIT    5;

-- Part 2: Top 5 countries by average CLV
-- CLV simplified: average total spend per user within each country
WITH customer_lifetime_spend AS (
    SELECT
        u.user_id,
        u.country,
        SUM(conv.purchase_amount) AS total_user_spend
    FROM      `marketing_usecase.users`             AS u
    JOIN      `marketing_usecase.event_performance` AS ep   ON u.user_id       = ep.u_id
    JOIN      `marketing_usecase.conversions`       AS conv ON ep.conversion_id = conv.conversion_id
    GROUP BY  u.user_id, u.country
)

SELECT
    country,
    COUNT(DISTINCT user_id)         AS unique_customers,
    ROUND(AVG(total_user_spend), 2) AS average_clv
FROM  customer_lifetime_spend
GROUP BY country
ORDER BY average_clv DESC
LIMIT 5;


-- -------------------------------------------------------
-- B4. Device Analysis
-- Compares CTR and conversion rate across device types.
-- Calculates the full funnel per device to identify
-- whether mobile, desktop, or tablet users engage more.
-- -------------------------------------------------------
WITH device_stats AS (
    SELECT
        u.device_type,
        COUNT(DISTINCT ep.impression_id) AS impressions,
        COUNT(DISTINCT ep.click_id)      AS clicks,
        COUNT(DISTINCT ep.conversion_id) AS conversions
    FROM      `marketing_usecase.event_performance` AS ep
    JOIN      `marketing_usecase.users`             AS u ON ep.u_id = u.user_id
    GROUP BY  u.device_type
)

SELECT
    device_type,
    impressions,
    clicks,
    conversions,
    ROUND(SAFE_DIVIDE(clicks, impressions) * 100, 2)      AS ctr_percentage,
    ROUND(SAFE_DIVIDE(conversions, clicks) * 100, 2)      AS conversion_rate,
    ROUND(SAFE_DIVIDE(conversions, impressions) * 100, 2) AS overall_rate
FROM  device_stats
ORDER BY conversion_rate DESC;


-- -------------------------------------------------------
-- B5. Top Products by Revenue
-- Ranks products by total revenue and purchase count.
-- Note: avg_purchase_value was intentionally excluded —
-- prices in this synthetic dataset are randomly generated
-- ($13–$499 for the same product), making averages misleading.
-- -------------------------------------------------------
SELECT
    conv.product_purchased,
    COUNT(DISTINCT ep.conversion_id)    AS total_purchases,
    ROUND(SUM(conv.purchase_amount), 2) AS total_revenue
FROM      `marketing_usecase.event_performance` AS ep
JOIN      `marketing_usecase.conversions`       AS conv ON ep.conversion_id = conv.conversion_id
GROUP BY  conv.product_purchased
ORDER BY  total_revenue DESC
LIMIT     10;


-- -------------------------------------------------------
-- B6. Efficient Campaigns – Below Average CPC
-- Filters campaigns whose CPC is lower than the global average.
-- Uses AVG() as a window function to compare each campaign
-- against the overall average in a single query.
-- -------------------------------------------------------
WITH campaign_cpc_base AS (
    SELECT
        c.campaign_name,
        c.budget,
        COUNT(DISTINCT ep.click_id)                        AS total_clicks,
        SAFE_DIVIDE(c.budget, COUNT(DISTINCT ep.click_id)) AS campaign_cpc
    FROM      `marketing_usecase.campaigns`         AS c
    LEFT JOIN `marketing_usecase.event_performance` AS ep ON c.campaign_id = ep.campaign_id
    GROUP BY  c.campaign_id, c.campaign_name, c.budget
    HAVING    total_clicks > 0
),

cpc_with_avg AS (
    SELECT
        *,
        AVG(campaign_cpc) OVER() AS global_avg_cpc
    FROM campaign_cpc_base
)

SELECT
    campaign_name,
    budget,
    total_clicks,
    ROUND(campaign_cpc, 2)   AS campaign_cpc,
    ROUND(global_avg_cpc, 2) AS global_avg_cpc
FROM  cpc_with_avg
WHERE campaign_cpc < global_avg_cpc
ORDER BY campaign_cpc ASC;


-- -------------------------------------------------------
-- B7. CAC per Campaign
-- CAC = Budget / Unique Customers Acquired
-- Sorted from most to least efficient (lowest CAC first).
-- -------------------------------------------------------
WITH campaign_acquisitions AS (
    SELECT
        campaign_id,
        COUNT(DISTINCT u_id) AS unique_customers_acquired
    FROM  `marketing_usecase.event_performance`
    WHERE conversion_id IS NOT NULL
    GROUP BY campaign_id
)

SELECT
    c.campaign_name,
    c.budget                                                      AS campaign_budget,
    COALESCE(ca.unique_customers_acquired, 0)                     AS customers_acquired,
    ROUND(SAFE_DIVIDE(c.budget, ca.unique_customers_acquired), 2) AS cac
FROM      `marketing_usecase.campaigns` AS c
LEFT JOIN campaign_acquisitions         AS ca ON c.campaign_id = ca.campaign_id
ORDER BY  cac ASC;


-- -------------------------------------------------------
-- B8. Best Ad per Campaign – Lowest CAC
-- Finds the single most cost-efficient ad within each campaign.
-- Uses ROW_NUMBER() OVER(PARTITION BY) to rank ads within
-- each campaign and return only rank 1.
-- -------------------------------------------------------
WITH ad_performance AS (
    SELECT
        c.campaign_name,
        a.ad_name,
        c.budget,
        COUNT(DISTINCT ep.u_id)                        AS customers_acquired,
        SAFE_DIVIDE(c.budget, COUNT(DISTINCT ep.u_id)) AS ad_cac
    FROM      `marketing_usecase.campaigns`         AS c
    JOIN      `marketing_usecase.event_performance` AS ep ON c.campaign_id = ep.campaign_id
    JOIN      `marketing_usecase.ads`               AS a  ON ep.ad_id      = a.ad_id
    WHERE     ep.conversion_id IS NOT NULL
    GROUP BY  c.campaign_name, a.ad_name, c.budget
),

ranked_ads AS (
    SELECT
        *,
        ROW_NUMBER() OVER (PARTITION BY campaign_name ORDER BY ad_cac ASC) AS rank_num
    FROM ad_performance
)

SELECT
    campaign_name,
    ad_name,
    customers_acquired,
    ROUND(ad_cac, 2) AS lowest_cac
FROM  ranked_ads
WHERE rank_num = 1
ORDER BY lowest_cac ASC;
