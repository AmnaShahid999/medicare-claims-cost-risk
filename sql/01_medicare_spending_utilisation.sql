-- Question: How much of total spending comes from the most expensive members?
-- Findings (synthetic 2008 data, members with no HMO months):
-- Top 1% of members  = 18% of spending
-- Top 5% of members  = 49% of spending
-- Top 10% of members = 66.2% of spending

with total_cost as (
  select
    DESYNPUF_ID,
    MEDREIMB_IP + MEDREIMB_OP + MEDREIMB_CAR as cost
  from raw.beneficiary_2008
  where BENE_HMO_CVRAGE_TOT_MONS = 0
),
ranked as (
  select
    cost,
    ntile(100) over (order by cost desc) as cost_group
  from total_cost
)
select
  round(100 * sum(if(cost_group <= 1, cost, 0)) / sum(cost), 1) as top_1_pct_share,
  round(100 * sum(if(cost_group <= 5, cost, 0)) / sum(cost), 1) as top_5_pct_share,
  round(100 * sum(if(cost_group <= 10, cost, 0)) / sum(cost), 1) as top_10_pct_share
from ranked