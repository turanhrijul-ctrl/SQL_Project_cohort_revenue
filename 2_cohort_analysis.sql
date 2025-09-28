select 
	cohort_year,
	COUNT(distinct customerkey) as total_customers,
	SUM(total_net_revenue) as total_revenue,
	SUM(total_net_revenue) / COUNT(distinct customerkey) as customer_revenue
from cohort_analysis
where orderdate = first_purchase_date
group by
	cohort_year
