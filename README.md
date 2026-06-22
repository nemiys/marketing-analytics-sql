# 📊 Marketing Analytics – Digital Advertising

SQL-based end-to-end marketing performance analysis for an online advertising platform.
Written in **BigQuery SQL**, organized as a two-part analysis:
- **Part A** – General campaign performance overview
- **Part B** – Targeted deep dives into specific segments and metrics

---

## 📁 Dataset

The dataset was provided as part of the **UpScale Analytics** course by Ram Kedem.
It simulates a real-world online advertising ecosystem with the following tables:

| Table | Description |
|---|---|
| `users` | User demographics: age, gender, country, device type |
| `campaigns` | Campaign metadata: name, budget, dates, target audience |
| `ads` | Ad details: format (banner/native/interstitial), size, type |
| `impressions` | Timestamp of each ad impression |
| `clicks` | Click events: device, OS, browser, location |
| `conversions` | Purchase events: amount, product, timestamp |
| `event_performance` | Central fact table linking all of the above |

---

## 📐 Database Schema

![Database Schema](schema.png)

`event_performance` is the central fact table — every row represents a single event
(impression, click, or conversion) linked to a user, campaign, and ad.

---

## 🔍 Analysis Structure

### Part A – Campaign Performance
*General overview across all users and campaigns*

| # | Query | Metric | Description | SQL Technique |
|---|---|---|---|---|
| A1 | Overview | – | Dataset snapshot: campaigns, users, events, countries | `COUNT DISTINCT` across multiple joined tables |
| A2 | Funnel Analysis | CTR + CVR | Full journey: impression → click → conversion per campaign | CTE + `SAFE_DIVIDE` |
| A3 | Conversion Rate | CVR | Top 3 and Bottom 3 campaigns by conversion rate | `DENSE_RANK() OVER()` + `UNION ALL` |
| A4 | CPC + ROAS | CPC, ROAS | Cost per click and revenue per dollar spent | `LEFT JOIN` + `COALESCE` + `SAFE_DIVIDE` |
| A5 | ROI | ROI | Profitability of each campaign | CTE + `COALESCE` + `SAFE_DIVIDE` |

### Part B – Deep Dives
*Segmented analysis to uncover specific patterns*

| # | Query | Segment | Description | SQL Technique |
|---|---|---|---|---|
| B1 | CTR by Gender | Ages 18–34 | CTR breakdown by male vs female per campaign | `COUNTIF` manual pivot |
| B2 | CTR by Ad Format × Size | Female, 18–34 | CTR pivot by format and size — two approaches shown | Approach A: `COUNTIF` pivot · Approach B: CTE + `AVG(CASE WHEN)` |
| B3 | Country Analysis | Top 5 | Conversion rate and average CLV by country | Two-level aggregation (user → country) |
| B4 | Device Analysis | All users | CTR and conversion rate by device type | CTE + `SAFE_DIVIDE` |
| B5 | Top Products | All users | Revenue and purchase volume by product | `GROUP BY` + `SUM` |
| B6 | Efficient Campaigns | Below-avg CPC | Campaigns with CPC lower than global average | `AVG() OVER()` window function |
| B7 | CAC by Campaign | All campaigns | Customer acquisition cost per campaign | CTE + `COALESCE` + `SAFE_DIVIDE` |
| B8 | Best Ad per Campaign | All campaigns | Most cost-efficient ad within each campaign | `ROW_NUMBER() OVER(PARTITION BY)` |

---

## 🛠️ SQL Techniques Used

| Technique | Purpose | Where Used |
|---|---|---|
| **CTEs** (`WITH`) | Breaks complex logic into readable, reusable steps instead of deeply nested subqueries | A2, A3, A4, A5, B2, B3, B4, B6, B7, B8 |
| **`SAFE_DIVIDE`** | Prevents division-by-zero errors — returns NULL instead of crashing (BigQuery-native) | All rate calculations |
| **`COUNT DISTINCT`** | Avoids double-counting events that appear in multiple rows of the fact table | All queries |
| **`COALESCE`** | Replaces NULL with a default value — keeps campaigns with zero revenue in results | A4, A5, B7 |
| **`DENSE_RANK() OVER()`** | Ranks rows while correctly assigning equal rank to ties — used instead of ROW_NUMBER to avoid arbitrary ordering | A3 |
| **`ROW_NUMBER() OVER(PARTITION BY)`** | Returns exactly one row per group — used to extract the single best ad per campaign | B8 |
| **`AVG() OVER()`** | Calculates a global average alongside each row without a subquery — used to compare each campaign to the overall mean | B6 |
| **`UNION ALL`** | Combines top and bottom ranked results into one output — faster than UNION as it skips deduplication | A3 |
| **Conditional aggregation** (`COUNTIF`, `AVG(CASE WHEN)`) | Computes metrics for multiple segments in a single pass — used to pivot gender and ad size into columns | B1, B2 |
| **Manual pivot** | Transforms row-level data into a column-per-segment format for easier side-by-side comparison | B1, B2 |
| **Two-level aggregation** | Aggregates first at user level, then at country level — required for correct CLV calculation | B3 |
| **`LEFT JOIN` vs `INNER JOIN`** | LEFT JOIN preserves campaigns with no conversions; INNER JOIN would silently drop them from results | A4, A5, B7 |

---

## 💡 Key Findings

> **Note:** The dataset used in this project is synthetic (provided for learning purposes), so the findings below are not intended as real business conclusions. The goal is to demonstrate what business questions SQL can answer and what kind of insights each query surfaces.

**Funnel:**
Both funnel stages show similar drop-off rates (~33% CTR, ~30% click-to-conversion).
Notably, one in three users who click end up purchasing — suggesting strong audience targeting across all campaigns.

**Campaigns:**
"Fully-configurable actuating algorithm" leads consistently across CTR, conversion rate, and overall funnel performance.
"Optional radical leverage" is the outlier — highest impressions but lowest CTR — suggesting a potential audience-targeting issue.

**Cost & Profitability:**
Most campaigns show near-zero or negative ROI, meaning ad spend roughly equals revenue generated.
"Digitized neutral open architecture" is the exception — lowest CPC ($10) and highest ROI (807%), suggesting it was significantly underbudgeted relative to its performance.

**Devices:**
Performance is largely consistent across device types (differences of ~5% or less).
No single device dramatically outperforms the others, suggesting campaigns are well-optimized for all platforms.

**Products:**
Headphones lead in total revenue despite not being the most purchased product — driven by higher average transaction values.
E-Reader shows the opposite: most purchases but lowest revenue, indicating lower price points.

**Geography:**
Bahrain achieves a 100% conversion rate — however, the small sample size means this finding should be interpreted with caution.

---

## 📂 Files

| File | Description |
|---|---|
| `marketing_analysis_final.sql` | All 13 queries, organized by section with comments |
| `results.md` | Query results and business insights |

---

## 👤 Author

**Nemi Yossef Hai**
[LinkedIn](https://www.linkedin.com/in/nemi-yossef-hai) · nemiys@gmail.com

---

## 📝 Notes

- SQL code written independently; documentation prepared with AI assistance
