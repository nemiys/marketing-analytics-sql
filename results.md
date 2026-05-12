# 📈 Query Results & Business Insights

## ⚠️ Important Context

This analysis is based on a **synthetic dataset** provided for learning purposes.
Before interpreting any finding, two structural limitations must be kept in mind:

**1. Small sample size:**
The dataset contains only 100 users, ~300 impressions per campaign, and fewer than
40 purchases per product. At this scale, most differences between groups are too small
to be statistically meaningful. A real-world analysis would require thousands of events
per segment before drawing conclusions.

**2. Geographic coverage vs. depth:**
78 countries with 100 users means an average of 1.28 users per country.
Any country-level finding in this dataset should be treated as anecdotal, not actionable.

**3. Synthetic pricing:**
Purchase amounts are randomly generated ($13–$499 for the same product),
making any revenue or average-order-value comparison between products unreliable.

With these limitations in mind, findings are presented below with explicit notes
on where differences are meaningful vs. where they are likely noise.

---

## Part A – Campaign Performance

### A1. Overview

| Metric | Value |
|---|---|
| Total Campaigns | 10 |
| Total Users | 100 |
| Total Impressions | 3,000 |
| Total Clicks | 1,000 |
| Total Conversions | 300 |
| Total Countries | 78 |
| Total Ad Formats | 3 |

**Note:**
Overall CTR of 33% and click-to-conversion rate of 30% are far above real-world benchmarks
(typical CTR: 0.1–2%; typical conversion rate: 2–5%). This confirms the synthetic nature
of the data and means absolute values should not be compared to industry standards.

---

### A2. Funnel Analysis

| Campaign | Impressions | Clicks | Conversions | Impression→Click% | Click→Conv% | Overall% |
|---|---|---|---|---|---|---|
| Fully-configurable actuating algorithm | 297 | 107 | 40 | 36.03 | 37.38 | 13.47 |
| Reverse-engineered tangible moderator | 290 | 103 | 31 | 35.52 | 30.10 | 10.69 |
| Inverse multimedia utilization | 295 | 102 | 30 | 34.58 | 29.41 | 10.17 |
| Adaptive web-enabled algorithm | 310 | 103 | 31 | 33.23 | 30.10 | 10.00 |
| Proactive multi-tasking Local Area Network | 301 | 107 | 30 | 35.55 | 28.04 | 9.97 |
| Digitized neutral open architecture | 282 | 98 | 28 | 34.75 | 28.57 | 9.93 |
| Business-focused 5thgeneration protocol | 310 | 105 | 30 | 33.87 | 28.57 | 9.68 |
| Operative systematic archive | 296 | 95 | 27 | 32.09 | 28.42 | 9.12 |
| Intuitive regional hardware | 291 | 88 | 26 | 30.24 | 29.55 | 8.93 |
| Optional radical leverage | 328 | 92 | 27 | 28.05 | 29.35 | 8.23 |

**Critical note:**
The overall funnel range is narrow — 8.23% to 13.47%, a spread of only ~5 points.
CTR ranges from 28% to 36% — also a small spread.
With ~300 impressions per campaign, these differences are unlikely to be statistically
significant. The main takeaway is that **all campaigns perform similarly**,
rather than that any one campaign is dramatically superior.
"Fully-configurable" leads consistently but the margin is modest.

---

### A3. Conversion Rate – Top 3 and Bottom 3

| Campaign | Conversion Rate | Rank |
|---|---|---|
| Fully-configurable actuating algorithm | 37.38% | Top 1 |
| Reverse-engineered tangible moderator | 30.10% | Top 2 |
| Adaptive web-enabled algorithm | 30.10% | Top 2 |
| Intuitive regional hardware | 29.55% | Top 3 |
| Proactive multi-tasking Local Area Network | 28.04% | Bottom 1 |
| Operative systematic archive | 28.42% | Bottom 2 |
| Business-focused 5thgeneration protocol | 28.57% | Bottom 3 |
| Digitized neutral open architecture | 28.57% | Bottom 3 |

**Critical note:**
The gap between top and bottom is ~9 percentage points across 107 clicks at most.
"Fully-configurable" leads at 37.38% — about 7 points above second place, which is
the most notable gap in this table, but still based on a small sample.
The "bottom 3" campaigns cluster tightly between 28–29%, suggesting no meaningful
difference among them — the ranking is likely driven by random variation.

---

### A4. CPC + ROAS

| Campaign | Budget | Revenue | CPC | ROAS |
|---|---|---|---|---|
| Digitized neutral open architecture | 980 | 8,893 | 10.00 | 9.07 |
| Business-focused 5thgeneration protocol | 4,320 | 6,860 | 41.14 | 1.59 |
| Optional radical leverage | 4,500 | 5,388 | 48.91 | 1.20 |
| Proactive multi-tasking Local Area Network | 6,270 | 7,812 | 58.60 | 1.25 |
| Fully-configurable actuating algorithm | 7,980 | 9,483 | 74.58 | 1.19 |
| Operative systematic archive | 6,680 | 6,561 | 70.32 | 0.98 |
| Inverse multimedia utilization | 7,340 | 7,192 | 71.96 | 0.98 |
| Adaptive web-enabled algorithm | 8,180 | 7,855 | 79.42 | 0.96 |
| Reverse-engineered tangible moderator | 8,560 | 8,551 | 83.11 | 1.00 |
| Intuitive regional hardware | 7,940 | 6,013 | 90.23 | 0.76 |

**Critical note:**
"Digitized neutral open architecture" is a genuine outlier — CPC of $10 vs. an average
of ~$63 across all campaigns (6x lower), and ROAS of 9x vs. ~1x for all others.
This is the **only finding in this dataset that is clearly and consistently significant.**
However, its budget is just $980 — far smaller than others ($4,000–$8,500).
In a real scenario this could reflect a niche audience, a short runtime, or a data anomaly.

The remaining campaigns cluster between $41–$90 CPC and 0.76–1.59 ROAS.
These differences are moderate and not clearly actionable at this sample size.

---

### A5. ROI

| Campaign | Budget | Revenue | ROI% |
|---|---|---|---|
| Digitized neutral open architecture | 980 | 8,893 | 807% |
| Business-focused 5thgeneration protocol | 4,320 | 6,860 | 59% |
| Proactive multi-tasking Local Area Network | 6,270 | 7,812 | 25% |
| Optional radical leverage | 4,500 | 5,388 | 20% |
| Fully-configurable actuating algorithm | 7,980 | 9,483 | 19% |
| Reverse-engineered tangible moderator | 8,560 | 8,551 | 0% |
| Inverse multimedia utilization | 7,340 | 7,192 | -2% |
| Operative systematic archive | 6,680 | 6,561 | -2% |
| Adaptive web-enabled algorithm | 8,180 | 7,855 | -4% |
| Intuitive regional hardware | 7,940 | 6,013 | -24% |

**Critical note:**
The 807% ROI for "Digitized" is mathematically correct but potentially misleading —
it is driven entirely by the unusually low budget ($980), not by exceptional performance.
In absolute terms it generated $8,893 in revenue, similar to other campaigns.

Excluding "Digitized", the remaining campaigns range from -24% to +59% ROI.
Five out of nine show negative or near-zero ROI, meaning ad spend roughly equals
or exceeds revenue. This is a meaningful pattern — but since revenue is based on
randomly generated prices, the absolute ROI figures should not be taken at face value.

---

## Part B – Deep Dives

### B1. CTR by Gender (Ages 18–34)

| Campaign | CTR Male% | CTR Female% |
|---|---|---|
| Adaptive web-enabled algorithm | 34.48 | 29.31 |
| Business-focused 5thgeneration protocol | 30.43 | 36.21 |
| Digitized neutral open architecture | 30.36 | 36.84 |
| Fully-configurable actuating algorithm | 26.32 | 34.78 |
| Intuitive regional hardware | 21.31 | 31.25 |
| Inverse multimedia utilization | 39.29 | 35.29 |
| Operative systematic archive | 21.74 | 42.86 |
| Optional radical leverage | 34.55 | 29.41 |

**Critical note:**
Most gender gaps are in the range of 3–10 points — small enough to be noise at this
sample size. The one exception is "Operative systematic archive" (21.74% male vs 42.86%
female, a ~21-point gap), which is the only gender finding worth noting.
Even this should be verified with a larger sample before acting on it.

---

### B2. CTR by Ad Format × Size (Female users, Ages 18–34)

| Ad Format | 160x600 | 300x250 | 320x50 | 728x90 |
|---|---|---|---|---|
| Banner | 31.25% | 34.29% | 42.11% | 32.18% |
| Interstitial | 33.33% | NULL | 44.83% | 33.33% |
| Native | 33.33% | 37.78% | 32.26% | 37.08% |

**Critical note:**
Each cell in this table represents a very small number of impressions — likely fewer
than 20–30 per cell. Differences of 5–10 points at that scale are not reliable.
The 320×50 column appears higher for Banner and Interstitial, but this could easily
be random variation. The NULL in Interstitial × 300x250 indicates no data for that
combination, which further limits the analysis.
In a real dataset with thousands of impressions per cell, this pivot would be valuable.

---

### B3. Country Analysis

**Conversion Rate – Top 5 Countries**

| Country | Clicks | Conversions | Conversion Rate% |
|---|---|---|---|
| Bahrain | 4 | 4 | 100.00 |
| United States Virgin Islands | 5 | 4 | 80.00 |
| Falkland Islands | 3 | 2 | 66.67 |
| Peru | 11 | 7 | 63.64 |
| Somalia | 5 | 3 | 60.00 |

**CLV – Top 5 Countries**

| Country | Unique Customers | Average CLV |
|---|---|---|
| Barbados | 2 | 2,550.90 |
| Austria | 5 | 1,832.74 |
| Gambia | 3 | 1,624.34 |
| Bahrain | 2 | 1,562.43 |
| Panama | 4 | 1,527.29 |

**Critical note:**
These are the least reliable findings in the entire analysis.
The top conversion rate countries have 3–5 clicks each — a single additional click
without a conversion would drop Bahrain from 100% to 75%.
CLV figures are based on 2–5 customers per country, and prices are randomly generated.
**No business decision should be based on these numbers.**
The value here is methodological — demonstrating how to structure a geographic analysis —
not the specific findings.

---

### B4. Device Analysis

| Device | Impressions | Clicks | Conversions | CTR% | Click→Conv% | Overall% |
|---|---|---|---|---|---|---|
| Tablet | 1,148 | 361 | 120 | 31.45 | 33.24 | 10.45 |
| Desktop | 782 | 283 | 80 | 36.19 | 28.27 | 10.23 |
| Mobile | 1,070 | 356 | 100 | 33.27 | 28.09 | 9.35 |

**Critical note:**
This is one of the more reliable analyses in the dataset — sample sizes are larger
(700–1,100 impressions per device) and the finding is consistent: **differences between
devices are small (~5% or less across all metrics), suggesting no device dramatically
outperforms the others.**
The absence of a strong signal is itself a valid finding: campaigns appear to be
reasonably well-optimized across all platforms.

---

### B5. Top Products by Revenue

| Product | Purchases | Total Revenue |
|---|---|---|
| Headphones | 38 | 10,502 |
| Tablet | 34 | 9,173 |
| Smartphone | 34 | 8,837 |
| E-Reader | 39 | 8,745 |
| Portable Bluetooth Speaker | 35 | 8,310 |
| Smartwatch | 30 | 7,510 |
| Laptop | 30 | 7,353 |
| Virtual Reality Headset | 32 | 7,337 |
| Fitness Tracker | 28 | 6,839 |

**Critical note:**
Revenue differences between products (~35% spread from top to bottom) are moderate,
but since prices are randomly generated, this ranking is not meaningful in absolute terms.
Purchase volume (28–39 per product) is more reliable as a relative indicator,
though still a small sample.
The structural insight — that purchase count and revenue rank don't always align —
is valid and worth demonstrating, even if the specific numbers are synthetic.

---

### B6. Efficient Campaigns (Below Average CPC)

| Campaign | Budget | Clicks | CPC | Avg CPC |
|---|---|---|---|---|
| Digitized neutral open architecture | 980 | 98 | 10.00 | 62.83 |
| Business-focused 5thgeneration protocol | 4,320 | 105 | 41.14 | 62.83 |
| Optional radical leverage | 4,500 | 92 | 48.91 | 62.83 |
| Proactive multi-tasking Local Area Network | 6,270 | 107 | 58.60 | 62.83 |

**Critical note:**
"Digitized" is a clear and genuine outlier at $10 CPC.
The other three "efficient" campaigns ($41–$58) are only marginally below the average
of $62.83 — a difference of $4–$22. In practice, this gap is not operationally significant.
The query is valuable for demonstrating the use of window functions,
but the business finding is essentially: one campaign is a strong outlier, the rest are similar.

---

### B7. CAC by Campaign

| Campaign | Budget | Customers Acquired | CAC |
|---|---|---|---|
| Digitized neutral open architecture | 980 | 24 | 40.83 |
| Business-focused 5thgeneration protocol | 4,320 | 27 | 160.00 |
| Optional radical leverage | 4,500 | 25 | 180.00 |
| Proactive multi-tasking Local Area Network | 6,270 | 25 | 250.80 |
| Fully-configurable actuating algorithm | 7,980 | 33 | 241.82 |
| Inverse multimedia utilization | 7,340 | 26 | 282.31 |
| Adaptive web-enabled algorithm | 8,180 | 29 | 282.07 |
| Operative systematic archive | 6,680 | 23 | 290.43 |
| Intuitive regional hardware | 7,940 | 24 | 330.83 |
| Reverse-engineered tangible moderator | 8,560 | 25 | 342.40 |

**Critical note:**
Again, "Digitized" is the clear outlier ($40.83 vs. $160+ for all others).
Among the remaining nine campaigns, CAC ranges from $160 to $342 — a real spread,
but with only 23–33 customers acquired per campaign, the ranking is not statistically robust.
"Fully-configurable" acquires the most customers (33) at a mid-range CAC ($241),
which may be a more balanced result than the extremes suggest.

---

### B8. Best Ad per Campaign (Lowest CAC)

| Campaign | Best Ad | Customers Acquired | Lowest CAC |
|---|---|---|---|
| Digitized neutral open architecture | strategize B2B schemas | 11 | 89.09 |
| Business-focused 5thgeneration protocol | brand web-enabled e-business | 13 | 332.31 |
| Fully-configurable actuating algorithm | brand world-class technologies | 15 | 532.00 |
| Inverse multimedia utilization | drive synergistic systems | 14 | 524.29 |
| Optional radical leverage | embrace wireless paradigms | 9 | 500.00 |
| Proactive multi-tasking Local Area Network | e-enable B2B markets | 11 | 570.00 |
| Adaptive web-enabled algorithm | reinvent innovative experiences | 14 | 584.29 |
| Operative systematic archive | synergize next-generation partnerships | 11 | 607.27 |
| Reverse-engineered tangible moderator | re-contextualize 24/365 interfaces | 13 | 658.46 |
| Intuitive regional hardware | orchestrate distributed content | 11 | 721.82 |

**Critical note:**
Each "best ad" acquired only 9–15 customers — far too few for a reliable conclusion.
The CAC range ($89–$721) looks dramatic, but is largely explained by budget differences
between campaigns rather than true ad performance differences.
The value of this query is demonstrating ROW_NUMBER() OVER(PARTITION BY),
not the specific ad rankings.

---

## 📋 Summary & Limitations

### The one robust finding
Across every metric — CPC, ROAS, ROI, and CAC — **"Digitized neutral open architecture"
consistently stands out as a genuine outlier.** Its CPC is 6x lower than the average,
its ROAS is 9x vs. ~1x for all others, and its CAC is less than a quarter of the next best.
This is the only finding in this dataset that is clear, consistent, and not easily explained
by random variation. In a real scenario, this would warrant immediate investigation:
why is this campaign so much more efficient, and can it be scaled?

### What the data cannot tell us
Most other differences in this dataset — between campaigns, genders, devices, countries,
and products — are **small in magnitude and based on sample sizes too limited to be
statistically meaningful.** Rankings exist, but margins are narrow.

This is expected and intentional: the dataset was designed for practicing SQL techniques,
not for generating real business insights. The analysis demonstrates how to structure
a marketing analytics workflow — from overview to funnel to segmentation to cost metrics —
and how to apply SQL techniques like window functions, CTEs, and conditional aggregation
to answer business questions.

### What would make this analysis actionable
In a real-world setting, reliable conclusions would require:
- **At least 1,000+ events per segment** for conversion rate comparisons
- **Consistent pricing data** for any revenue or ROI analysis
- **Minimum 30–50 users per country** for geographic analysis
- **A/B test structure** to isolate the effect of individual variables (ad format, device, etc.)
