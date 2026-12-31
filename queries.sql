-- NJ Hospital Cost Analysis
-- Data: CMS Medicare Inpatient Hospitals by Provider and Service, 2024 (New Jersey)
-- Table: nj_hospital_charges (PostgreSQL on Supabase)

-- Q1. Which hospitals are in Camden?
select distinct "Rndrng_Prvdr_Org_Name"
from nj_hospital_charges
where "Rndrng_Prvdr_City" = 'Camden';

-- Q2. How many hospitals are in each city?
select "Rndrng_Prvdr_City", count(distinct "Rndrng_Prvdr_Org_Name") as hospitals
from nj_hospital_charges
group by "Rndrng_Prvdr_City"
order by hospitals desc;

-- Q3. What are the 10 most common diagnoses (by total patients)?
select "DRG_Desc", sum("Tot_Dschrgs") as total_patients
from nj_hospital_charges
group by "DRG_Desc"
order by total_patients desc
limit 10;

-- Q4. Overall, how much do NJ hospitals bill compared to what they are actually paid?
-- (weighted by number of patients)
select round((sum("Avg_Submtd_Cvrd_Chrg" * "Tot_Dschrgs")
            / sum("Avg_Tot_Pymt_Amt" * "Tot_Dschrgs"))::numeric, 1) as charge_to_payment
from nj_hospital_charges;
