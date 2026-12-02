## Marketing Performance Dashboard

**Analysis of Facebook Ads and Google Ads campaign performance using SQL and Tableau Public.**

[View Interactive Dashboard](https://public.tableau.com:9443/views/_17954678788010/Dashboard12?:language=en-US&:sid=&:redirect=auth&:display_count=n&:origin=viz_share_link)
---

## Project Overview

This project focuses on combining Facebook Ads and Google Ads campaign data, calculating key marketing metrics, and building an interactive dashboard to evaluate advertising channel and campaign performance.

## Tools & Technologies

- **SQL (PostgreSQL)** - data exploration, integration, and transformation.
- **DBeaver** - database management and SQL query development.
- **Tableau Public** - metric calculations, data visualization, and interactive dashboard development.

## Data Sources

The analysis uses four tables from the `ads_analysis_goit_course` database:

- `facebook_ads_basic_daily` - daily Facebook advertising campaign statistics.
- `facebook_campaign` - campaign reference table.
- `facebook_adset` - ad set reference table.
- `google_ads_basic_daily` - daily Google advertising campaign statistics.

## Project Workflow

### 1. Data Preparation Using SQL

- Explored database structure and column data types.
- Joined Facebook Ads data with campaign and ad set reference tables.
- Combined Facebook Ads and Google Ads data into a unified dataset.
- Handled missing values using `COALESCE`.
- Decoded UTM parameters.
- Prepared the final dataset for Tableau Public.

### 2. Marketing Metrics Calculation in Tableau

Calculated the following marketing metrics:

- **CTR** - Click Through Rate
- **CPC** - Cost Per Click
- **CPM** - Cost Per Mille
- **CPL** - Cost Per Lead
- **ROMI** - Return On Marketing Investment
- **Clicks to Leads Conversion**
- **Reach to Leads Conversion**

Also used **FIXED LOD expressions** to calculate monthly advertising spend and leads, and calculated the correlation between these metrics.

### 3. Interactive Dashboard Development

The dashboard includes:

- **KPI Cards** - key marketing performance indicators.
- **Spend vs Leads Analysis** - monthly advertising spend and lead trends.
- **Metric Trend** - selected metric trends across advertising platforms.
- **Campaign Ranking** - ranking of advertising campaigns.
- **Campaign Efficiency Analysis** - comparison of campaign spend and performance.

Implemented:
- Interactive metric selection parameter.
- Filters for date range, advertising platform, campaign, ad set, and UTM campaign.
- Dashboard Filter Actions connecting visualizations.

## Key Results

| Metric | Value |
|:---|---:|
| Advertising Spend | $28,622,067 |
| Impressions | 70,807,692 |
| Clicks | 636,855 |
| Leads | 12,256 |
| CTR | 0.90% |
| CPC | 44.94 |
| CPL | 2,335 |
| CPM | 404.2 |
| ROMI | 1.22 |

The correlation coefficient between advertising spend and the number of leads is **0.9344**, indicating a strong positive relationship between these metrics within the analyzed dataset.

## Project Outcome

Developed an interactive marketing performance dashboard that enables users to:

- Compare Facebook Ads and Google Ads performance.
- Analyze individual campaign effectiveness.
- Monitor marketing metric trends.
- Explore the relationship between advertising spend and generated leads.
