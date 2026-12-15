use crm_analytics;
Show tables;
Select * from crm_leads;
Select * from crm_leads where lead_id IS null or lead_source is null or industry is null or lead_stage is null;
SELECT 
    SUM(CASE WHEN lead_id IS NULL THEN 1 ELSE 0 END) AS null_lead_id,
    SUM(CASE WHEN lead_source IS NULL THEN 1 ELSE 0 END) AS null_lead_source,
    SUM(CASE WHEN industry IS NULL THEN 1 ELSE 0 END) AS null_industry,
    SUM(CASE WHEN lead_stage IS NULL THEN 1 ELSE 0 END) AS null_lead_stage
FROM crm_leads;
SELECT 
    SUM(CASE WHEN TRIM(lead_source) = '' THEN 1 ELSE 0 END) AS blank_lead_source,
    SUM(CASE WHEN TRIM(industry) = '' THEN 1 ELSE 0 END) AS blank_industry,
    SUM(CASE WHEN TRIM(lead_stage) = '' THEN 1 ELSE 0 END) AS blank_lead_stage
FROM crm_leads;
SELECT lead_id, lead_source, industry, lead_stage, COUNT(*) AS duplicate_count
FROM crm_leads
GROUP BY lead_id, lead_source, industry, lead_stage
HAVING COUNT(*) > 1;
SELECT lead_id, COUNT(*) AS duplicate_count
FROM crm_leads GROUP BY lead_id HAVING COUNT(*) > 1;
SELECT DISTINCT lead_source FROM crm_leads ORDER BY lead_source;
SELECT DISTINCT industry FROM crm_leads ORDER BY industry;
SELECT DISTINCT lead_stage FROM crm_leads ORDER BY lead_stage;
UPDATE crm_leads SET lead_source = TRIM(lead_source), industry = TRIM(industry), lead_stage = TRIM(lead_stage);
UPDATE crm_leads SET industry = 'Unknown' WHERE industry IS NULL OR industry = '';
UPDATE crm_leads SET lead_source = 'Unknown' WHERE lead_source IS NULL OR lead_source = '';
UPDATE crm_leads SET lead_stage = 'Untouched' WHERE lead_stage IS NULL OR lead_stage = '';
CREATE TABLE crm_leads_clean AS SELECT DISTINCT * FROM crm_leads;
Drop table crm_leads;
Rename table crm_leads_clean to crm_leads;
select * from crm_leads;
select count(*) as total_leads from crm_leads;
select lead_source, count(*) as lead_count from crm_leads group by lead_source order by lead_count desc;
select industry, count(*) as lead_count from crm_leads group by industry order by lead_count desc;
select lead_stage, count(*) as lead_count from crm_leads group by lead_stage order by lead_count desc;
SELECT lead_source, COUNT(*) AS lead_count, ROUND(COUNT(*) * 100.0 / (SELECT COUNT(*) FROM crm_leads), 2) AS percentage
FROM crm_leads GROUP BY lead_source ORDER BY lead_count desc;
SELECT industry, COUNT(*) AS lead_count, ROUND(COUNT(*) * 100.0 / (SELECT COUNT(*) FROM crm_leads), 2) AS percentage
FROM crm_leads GROUP BY industry ORDER BY lead_count desc;
SELECT lead_stage, COUNT(*) AS lead_count, ROUND(COUNT(*) * 100.0 / (SELECT COUNT(*) FROM crm_leads), 2) AS percentage
FROM crm_leads GROUP BY lead_stage ORDER BY lead_count desc;
select lead_source, lead_stage, count(*) as lead_count from crm_leads group by lead_source, lead_stage order by lead_source, lead_count desc;
select industry, lead_stage, count(*) as lead_count from crm_leads group by industry, lead_stage order by industry, lead_count desc;
SELECT lead_source,
    SUM(CASE WHEN lead_stage = 'Converted' THEN 1 ELSE 0 END) AS converted_leads,
    COUNT(*) AS total_leads,
    ROUND(SUM(CASE WHEN lead_stage = 'Converted' THEN 1 ELSE 0 END) * 100.0 / COUNT(*), 2) AS conversion_rate
FROM crm_leads GROUP BY lead_source ORDER BY conversion_rate desc;
SELECT industry,
    SUM(CASE WHEN lead_stage = 'Converted' THEN 1 ELSE 0 END) AS converted_leads,
    COUNT(*) AS total_leads,
    ROUND(SUM(CASE WHEN lead_stage = 'Converted' THEN 1 ELSE 0 END) * 100.0 / COUNT(*), 2) AS conversion_rate
FROM crm_leads GROUP BY industry ORDER BY conversion_rate desc;
SELECT 
    COUNT(*) AS total_leads,
    SUM(CASE WHEN lead_stage = 'Converted' THEN 1 ELSE 0 END) AS converted_leads,
    SUM(CASE WHEN lead_stage = 'Disqualified' THEN 1 ELSE 0 END) AS disqualified_leads,
    SUM(CASE WHEN lead_stage IN ('Prospect', 'Nurturing', 'MQL', 'SQL', 'Qualified') THEN 1 ELSE 0 END) AS open_leads,
    ROUND(SUM(CASE WHEN lead_stage = 'Converted' THEN 1 ELSE 0 END) * 100.0 / COUNT(*), 2) AS conversion_rate,
    ROUND(SUM(CASE WHEN lead_stage = 'Disqualified' THEN 1 ELSE 0 END) * 100.0 / COUNT(*), 2) AS disqualification_rate
FROM crm_leads;
select lead_source, count(*) as lead_count from crm_leads group by lead_source order by lead_count desc limit 5;
select industry, count(*) as lead_count from crm_leads group by industry order by lead_count desc limit 5;
select lead_source, count(*) as lead_count from crm_leads group by lead_source having count(*) < 10 order by lead_count;
SELECT lead_source, lead_count, RANK() OVER (ORDER BY lead_count DESC) AS source_rank
FROM (SELECT lead_source, COUNT(*) AS lead_count FROM crm_leads GROUP BY lead_source) AS t;
SELECT lead_stage, lead_count, SUM(lead_count) OVER (ORDER BY lead_count DESC) AS running_total
FROM (SELECT lead_stage, COUNT(*) AS lead_count FROM crm_leads GROUP BY lead_stage) AS t;
select * from crm_leads where lead_stage = 'Converted';
select * from crm_leads where lead_stage = 'Disqualified';
select * from crm_leads where lead_stage in ('Qualified', 'Untouched');

/* =========================================================
   OPPORTUNITY QUERIES
   Assumed table: crm_opportunities
   Assumed columns:
   opportunity_id, opportunity_name, account_name, lead_id,
   opportunity_stage, amount, probability, close_date,
   created_date, owner_name
   Adjust column names below if your table uses different names.
   ========================================================= */

-- 1. View all opportunities
SELECT * FROM crm_opportunities;

-- 2. Total number of opportunities
SELECT COUNT(*) AS total_opportunities
FROM crm_opportunities;

-- 3. Check missing values in important opportunity columns
SELECT *
FROM crm_opportunities
WHERE opportunity_id IS NULL
   OR opportunity_name IS NULL
   OR opportunity_stage IS NULL
   OR amount IS NULL
   OR close_date IS NULL;

-- 4. Count NULL values by column
SELECT
    SUM(CASE WHEN opportunity_id IS NULL THEN 1 ELSE 0 END) AS null_opportunity_id,
    SUM(CASE WHEN opportunity_name IS NULL THEN 1 ELSE 0 END) AS null_opportunity_name,
    SUM(CASE WHEN opportunity_stage IS NULL THEN 1 ELSE 0 END) AS null_opportunity_stage,
    SUM(CASE WHEN amount IS NULL THEN 1 ELSE 0 END) AS null_amount,
    SUM(CASE WHEN close_date IS NULL THEN 1 ELSE 0 END) AS null_close_date
FROM crm_opportunities;

-- 5. Find duplicate opportunity IDs
SELECT opportunity_id, COUNT(*) AS duplicate_count
FROM crm_opportunities
GROUP BY opportunity_id
HAVING COUNT(*) > 1;

-- 6. View distinct opportunity stages
SELECT DISTINCT opportunity_stage
FROM crm_opportunities
ORDER BY opportunity_stage;

-- 7. Opportunity count by stage
SELECT opportunity_stage, COUNT(*) AS opportunity_count
FROM crm_opportunities
GROUP BY opportunity_stage
ORDER BY opportunity_count DESC;

-- 8. Total and average opportunity value
SELECT
    SUM(amount) AS total_opportunity_value,
    AVG(amount) AS average_opportunity_value,
    MIN(amount) AS minimum_opportunity_value,
    MAX(amount) AS maximum_opportunity_value
FROM crm_opportunities;

-- 9. Opportunity value and percentage by stage
SELECT
    opportunity_stage,
    COUNT(*) AS opportunity_count,
    SUM(amount) AS total_value,
    ROUND(
        COUNT(*) * 100.0 / (SELECT COUNT(*) FROM crm_opportunities), 2
    ) AS opportunity_percentage
FROM crm_opportunities
GROUP BY opportunity_stage
ORDER BY total_value DESC;

-- 10. Won opportunities
SELECT *
FROM crm_opportunities
WHERE opportunity_stage = 'Won';

-- 11. Lost opportunities
SELECT *
FROM crm_opportunities
WHERE opportunity_stage = 'Lost';

-- 12. Open opportunities (update stage names to match your data)
SELECT *
FROM crm_opportunities
WHERE opportunity_stage NOT IN ('Won', 'Lost');

-- 13. Win rate
SELECT
    SUM(CASE WHEN opportunity_stage = 'Won' THEN 1 ELSE 0 END) AS won_opportunities,
    SUM(CASE WHEN opportunity_stage = 'Lost' THEN 1 ELSE 0 END) AS lost_opportunities,
    COUNT(*) AS total_opportunities,
    ROUND(
        SUM(CASE WHEN opportunity_stage = 'Won' THEN 1 ELSE 0 END) * 100.0
        / NULLIF(
            SUM(CASE WHEN opportunity_stage IN ('Won', 'Lost') THEN 1 ELSE 0 END),
            0
        ), 2
    ) AS win_rate_percentage
FROM crm_opportunities;

-- 14. Revenue from won opportunities
SELECT SUM(amount) AS total_won_revenue
FROM crm_opportunities
WHERE opportunity_stage = 'Won';

-- 15. Pipeline value from open opportunities
SELECT SUM(amount) AS open_pipeline_value
FROM crm_opportunities
WHERE opportunity_stage NOT IN ('Won', 'Lost');

-- 16. Weighted pipeline forecast using probability (probability stored from 0 to 100)
SELECT
    SUM(amount * probability / 100.0) AS weighted_pipeline_value
FROM crm_opportunities
WHERE opportunity_stage NOT IN ('Won', 'Lost');

-- 17. Opportunity count and value by owner
SELECT
    owner_name,
    COUNT(*) AS opportunity_count,
    SUM(amount) AS total_opportunity_value
FROM crm_opportunities
GROUP BY owner_name
ORDER BY total_opportunity_value DESC;

-- 18. Opportunities closing this month
SELECT *
FROM crm_opportunities
WHERE close_date >= DATE_FORMAT(CURDATE(), '%Y-%m-01')
  AND close_date < DATE_ADD(DATE_FORMAT(CURDATE(), '%Y-%m-01'), INTERVAL 1 MONTH);

-- 19. Overdue open opportunities
SELECT *
FROM crm_opportunities
WHERE close_date < CURDATE()
  AND opportunity_stage NOT IN ('Won', 'Lost');

-- 20. Opportunities closing in the next 30 days
SELECT *
FROM crm_opportunities
WHERE close_date BETWEEN CURDATE() AND DATE_ADD(CURDATE(), INTERVAL 30 DAY)
  AND opportunity_stage NOT IN ('Won', 'Lost');

-- 21. Monthly opportunity creation trend
SELECT
    YEAR(created_date) AS created_year,
    MONTH(created_date) AS created_month,
    COUNT(*) AS opportunities_created,
    SUM(amount) AS total_opportunity_value
FROM crm_opportunities
GROUP BY YEAR(created_date), MONTH(created_date)
ORDER BY created_year, created_month;

-- 22. Monthly won revenue trend
SELECT
    YEAR(close_date) AS close_year,
    MONTH(close_date) AS close_month,
    SUM(amount) AS won_revenue
FROM crm_opportunities
WHERE opportunity_stage = 'Won'
GROUP BY YEAR(close_date), MONTH(close_date)
ORDER BY close_year, close_month;

-- 23. Top 5 opportunities by amount
SELECT opportunity_id, opportunity_name, account_name, amount, opportunity_stage
FROM crm_opportunities
ORDER BY amount DESC
LIMIT 5;

-- 24. Opportunities grouped by account
SELECT
    account_name,
    COUNT(*) AS opportunity_count,
    SUM(amount) AS total_opportunity_value
FROM crm_opportunities
GROUP BY account_name
ORDER BY total_opportunity_value DESC;

-- 25. Opportunity details with matching lead details
-- This assumes crm_opportunities.lead_id matches crm_leads.lead_id.
SELECT
    o.opportunity_id,
    o.opportunity_name,
    o.account_name,
    o.opportunity_stage,
    o.amount,
    l.lead_id,
    l.lead_source,
    l.industry,
    l.lead_stage
FROM crm_opportunities AS o
LEFT JOIN crm_leads AS l
    ON o.lead_id = l.lead_id;

-- 26. Opportunity count by lead source
SELECT
    l.lead_source,
    COUNT(o.opportunity_id) AS opportunity_count,
    SUM(o.amount) AS total_opportunity_value
FROM crm_opportunities AS o
LEFT JOIN crm_leads AS l
    ON o.lead_id = l.lead_id
GROUP BY l.lead_source
ORDER BY total_opportunity_value DESC;
