--Beneficiary dataset 
--Objective 1: How much of the total spending can be attributed to the top 10%? 

-- Findings (synthetic 2008 data, members with no HMO months):
-- Top 1% of members  = 18% of spending
-- Top 5% of members  = 49% of spending
-- Top 10% of members = 66.2% of spending

--Checking for duplicates
select 
count (*) as total_rows,
count (distinct DESYNPUF_ID) as total_members,
from `raw.beneficiary_2008`;

select 
count (*) as total_rows,
count (distinct DESYNPUF_ID) as total_members,
from `raw.beneficiary_2009`;

select 
count (*) as total_rows,
count (distinct DESYNPUF_ID) as total_members,
from `raw.beneficiary_2010`;

--Total cost for each member-this will be inpatient,outpatient and carrier ONLY paid by medicare (we also have values of other insurer + what the patient paid themselves), we also only want those who were covered by medicare only for the entire 12 months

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
ntile(10) over (order by cost desc) as cost_group #dividing the group into 10 equal parts.group 1 has the top 10% most expensive medicare cost
from total_cost
)

select
  round(100 * sum(if(cost_group = 1, cost, 0)) / sum(cost), 1) as top_10_pct_share #condition to caluclate cost only cost_group is 1 otherwise 0
from ranked

--In this synthetic 2008 sample, the most expensive 10% of members account for 66.2% of Medicare spending on hospital, outpatient and doctor care. That's to say One in ten members accounts for about two-thirds of the spending.

--checking for spending of top 5%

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
  ntile(20) over (order by cost desc) as cost_group #if there are five slices, each slice is 20%, 
  from total_cost
)

select
round (100* sum(if(cost_group=1,cost,0))/sum(cost),1) as top_5_pct_share
from ranked;

#top 5% most expensive, account for 49% of medicare spending in 2008 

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
  ntile(100) over (order by cost desc) as cost_group #if there is only 1 slice, each slice is 100%, 
  from total_cost
)

select
round (100* sum(if(cost_group=1,cost,0))/sum(cost),1) as top_1_pct_share
from ranked;

-- top 1% most expensive, account for 18% of medicare spending in 2008 