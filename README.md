# Medicare Claims Cost & Risk Analysis

**Status: in progress.** The cost analysis is done. The hospital claims analysis, predictive model and cost-benefit analysis are next.

## The question

A small group of members often drives most of a health insurer's costs. This project asks:

1. Where does the money go, and which members cost the most?
2. Which health conditions account for the most spending?
3. Do costs differ by age, sex and race?
4. Can we predict who will be high-cost next year?
5. Would a care program for those members pay for itself?

## Findings so far

All results are for 2008 and cover 89,462 members with no private plan (HMO) months.

### Spending is highly concentrated

| Most expensive members | Share of Medicare spending |
|---|---|
| Top 1% | 18% |
| Top 5% | 49% |
| Top 10% | 66.2% |

### Some conditions account for far more spending than their share of members

| Members with | Share of members | Share of spending | Average cost per member |
|---|---|---|---|
| Heart disease | 42% | 85% | $7,997 |
| Diabetes | 38% | 78% | $8,226 |
| Heart failure | 28% | 71% | $10,013 |
| Chronic kidney disease | 16% | 59% | $14,622 |
| Alzheimer's or dementia | 19% | 49% | $10,188 |
| COPD | 13% | 47% | $14,025 |
| Stroke | 4% | 19% | $17,517 |

- **Chronic kidney disease stands out:** 16% of members account for 59% of spending.
- **Stroke has the highest average cost per member**, but few members have it.
- Members can have several conditions, so the shares overlap and do not add up to 100%.

## Data

[CMS 2008-2010 Data Entrepreneurs' Synthetic Public Use File (DE-SynPUF)](https://www.cms.gov/Research-Statistics-Data-and-Systems/Downloadable-Public-Use-Files/SynPUFs/DE_Syn_PUF), Sample 1. The analysis so far uses the 2008 Beneficiary Summary file, which has one row per member.

The data files are not stored in this repo because of their size.

## Method

- **Cost** is what Medicare paid for hospital (inpatient), outpatient and doctor (carrier) care, added together for each member.
- **Members with any HMO months are left out**, because their costs are mostly missing from this data.
- **Member IDs are checked for duplicates** before the analysis.

## Limitations

- **The data is synthetic.** The results demonstrate the method and should not be read as facts about real Medicare patients.
- Costs do not include prescription drugs, the patient's share or payments by other insurers.
- Spending for members with a condition includes all of their care, not only care for that condition.
- Condition flags come from medical claims, so members who received no care have no recorded conditions and no costs. This can widen the gap between members with and without a condition.
- Some members were not covered for the full year, which can make them look less costly.

## Files

| File | What it does |
|---|---|
| `sql/01_medicare_spending_utilisation.sql` | Checks for duplicates and measures the share of spending from the top 1%, 5% and 10% of members |
| `sql/02_cost_by_condition.sql` | Compares cost across 11 chronic conditions |

## How to run it

1. Download the 2008 Beneficiary Summary file for [Sample 1](https://www.cms.gov/Research-Statistics-Data-and-Systems/Downloadable-Public-Use-Files/SynPUFs/DESample01).
2. In BigQuery, create a dataset called `raw` and load the file as a table called `beneficiary_2008`. The duplicate checks also use `beneficiary_2009` and `beneficiary_2010`.
3. Run the SQL files in order.

## Next steps

- [ ] Build one table with a row per member
- [ ] Analyze hospital claims: number of stays and length of stay
- [ ] Compare costs by number of conditions, age, sex and race
- [ ] Predict high-cost members in 2009 from 2008 information
- [ ] Estimate the costs and benefits of a care-management program

## Tools

SQL (Google BigQuery), Git and GitHub

## Author

**Amna Shahid** | [Website](https://amnashahid999.github.io) | [LinkedIn](https://www.linkedin.com/in/amna-shahid-)
