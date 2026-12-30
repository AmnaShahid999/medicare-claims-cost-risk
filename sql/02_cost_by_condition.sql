-- Obejctive: Which health conditions do the most expensive members have? Can we tell which health conditions are driving the costs?
--I have 11 conditions and I want to see which of these cost the most
--Column	Condition
/*
SP_ALZHDMTA	Alzheimer's or dementia
SP_CHF	Heart failure
SP_CHRNKIDN	Chronic kidney disease
SP_CNCR	Cancer
SP_COPD	Lung disease (COPD)
SP_DEPRESSN	Depression
SP_DIABETES	Diabetes
SP_ISCHMCHT	Heart disease (blocked arteries)
SP_OSTEOPRS	Osteoporosis
SP_RA_OA	Arthritis
SP_STRKETIA	Stroke
*/

--from the codebook-1 = yes, 2 = no
--How much do people with and without diabetes cost Medicare on avg in 2008?

select
'Diabetes' as condition_name,
SP_DIABETES as has_condition,
count (SP_DIABETES) as members,
avg(MEDREIMB_IP + MEDREIMB_OP + MEDREIMB_CAR) as avg_cost
from `raw.beneficiary_2008`
where BENE_HMO_CVRAGE_TOT_MONS=0
group by SP_DIABETES
union all

--People with no diabetes cost = $1373
--People with diabetes cost = $8226

--How much do people with and without heart failure cost Medicare on avg in 2008?

select
'Heart failure' as condition_name,
SP_CHF as has_condition,
count (SP_CHF) as members,
avg(MEDREIMB_IP + MEDREIMB_OP + MEDREIMB_CAR) as avg_cost
from `raw.beneficiary_2008`
where BENE_HMO_CVRAGE_TOT_MONS=0
group by SP_CHF
union all

--People with no heart failure cost = $1570
--People with heart failure cost = $10013

--How much do people with and without arthritis cost Medicare on avg in 2008?
select
'Arthritis' as condition_name,
SP_RA_OA as has_condition,
count (SP_RA_OA) as members,
avg(MEDREIMB_IP + MEDREIMB_OP + MEDREIMB_CAR) as avg_cost
from `raw.beneficiary_2008`
where BENE_HMO_CVRAGE_TOT_MONS=0
group by SP_RA_OA

Order by avg_cost DESC

--People with no arthritis cost = $2925
--People with arthritis cost = $9563

/*
Objective 2: Which conditions cost the most?
Average 2008 Medicare cost of members with and without each condition.
has_condition: 1 = yes, 2 = no
Members can have several conditions, so the groups overlap.
*/

with total_cost as (
  select
    *,
    MEDREIMB_IP + MEDREIMB_OP + MEDREIMB_CAR as cost
  from raw.beneficiary_2008
  where BENE_HMO_CVRAGE_TOT_MONS = 0
)

select
  'Diabetes' as condition_name,
  round(100 * countif(SP_DIABETES = 1) / count(*), 1) as pct_of_members,
  round(100 * sum(if(SP_DIABETES = 1, cost, 0)) / sum(cost), 1) as pct_of_cost,
  round(avg(if(SP_DIABETES = 1, cost, null))) as avg_cost
from total_cost
union all
select 'Heart failure', round(100 * countif(SP_CHF = 1) / count(*), 1), round(100 * sum(if(SP_CHF = 1, cost, 0)) / sum(cost), 1), round(avg(if(SP_CHF = 1, cost, null))) from total_cost
union all
select 'Chronic kidney disease', round(100 * countif(SP_CHRNKIDN = 1) / count(*), 1), round(100 * sum(if(SP_CHRNKIDN = 1, cost, 0)) / sum(cost), 1), round(avg(if(SP_CHRNKIDN = 1, cost, null))) from total_cost
union all
select 'Cancer', round(100 * countif(SP_CNCR = 1) / count(*), 1), round(100 * sum(if(SP_CNCR = 1, cost, 0)) / sum(cost), 1), round(avg(if(SP_CNCR = 1, cost, null))) from total_cost
union all
select 'COPD', round(100 * countif(SP_COPD = 1) / count(*), 1), round(100 * sum(if(SP_COPD = 1, cost, 0)) / sum(cost), 1), round(avg(if(SP_COPD = 1, cost, null))) from total_cost
union all
select 'Depression', round(100 * countif(SP_DEPRESSN = 1) / count(*), 1), round(100 * sum(if(SP_DEPRESSN = 1, cost, 0)) / sum(cost), 1), round(avg(if(SP_DEPRESSN = 1, cost, null))) from total_cost
union all
select 'Alzheimers or dementia', round(100 * countif(SP_ALZHDMTA = 1) / count(*), 1), round(100 * sum(if(SP_ALZHDMTA = 1, cost, 0)) / sum(cost), 1), round(avg(if(SP_ALZHDMTA = 1, cost, null))) from total_cost
union all
select 'Heart disease', round(100 * countif(SP_ISCHMCHT = 1) / count(*), 1), round(100 * sum(if(SP_ISCHMCHT = 1, cost, 0)) / sum(cost), 1), round(avg(if(SP_ISCHMCHT = 1, cost, null))) from total_cost
union all
select 'Osteoporosis', round(100 * countif(SP_OSTEOPRS = 1) / count(*), 1), round(100 * sum(if(SP_OSTEOPRS = 1, cost, 0)) / sum(cost), 1), round(avg(if(SP_OSTEOPRS = 1, cost, null))) from total_cost
union all
select 'Arthritis', round(100 * countif(SP_RA_OA = 1) / count(*), 1), round(100 * sum(if(SP_RA_OA = 1, cost, 0)) / sum(cost), 1), round(avg(if(SP_RA_OA = 1, cost, null))) from total_cost
union all
select 'Stroke', round(100 * countif(SP_STRKETIA = 1) / count(*), 1), round(100 * sum(if(SP_STRKETIA = 1, cost, 0)) / sum(cost), 1), round(avg(if(SP_STRKETIA = 1, cost, null))) from total_cost
order by pct_of_cost desc;

-- Results: 
--The most costly disease (most expensive per person) turns out to be stroke 
--The diseases that account for the most medicare spending are heart disease, diabetes, heart failure, kidney disease and dementia.