# QuickBite – Food Delivery Data Analytics

**LogicByte Data Analytics Internship | Batch 011 | Project 02**

## Project Overview

QuickBite is a food delivery analytics project focused on understanding order performance, delivery operations, customer retention, restaurant performance, and business trends.

The project uses Python, SQL, and Excel to clean and analyze operational data, build meaningful visualizations, and translate findings into actionable business recommendations.

## Tools & Technologies

- **Python:** Pandas, NumPy, Matplotlib, Seaborn
- **SQL:** SQLite, data joins, aggregations, business queries
- **Excel:** KPI summaries, city-level and monthly analysis
- **Jupyter Notebook:** Data cleaning, exploratory analysis, and insights

## Project Workflow

1. Audited the customer, order, restaurant, and rider datasets.
2. Cleaned and standardized the data, including timestamp validation.
3. Built SQL queries using joins, aggregations, and reconciliation checks.
4. Developed an Excel workbook containing KPI, city, and monthly summaries.
5. Created operational performance and cohort retention visualizations.
6. Prepared a process report with business recommendations.

## Key Findings

- **14,673** total orders were analyzed.
- **13,436** orders were delivered, while **1,237** were cancelled.
- **13,378** delivered orders had valid, measurable delivery times after excluding 58 records with missing or invalid timestamps.
- Total net revenue was **8,328,312**.
- Average delivery time was **33.44 minutes**.
- Average customer rating was **4.17**.
- Chennai had the highest city-level cancellation rate at **9.42%**.
- On-time first deliveries were associated with a higher repeat-order rate (**81.63%**) than late first deliveries (**68.22%**).

*The repeat-order comparison indicates an association, not proof of causation.*

## Repository Contents

| File | Description |
|---|---|
| `QuickBite_Notebook_Manikandan_M.ipynb` | Main Python analysis notebook |
| `QuickBite_Analysis_Manikandan_M.xlsx` | KPI and business analysis workbook |
| `QuickBite_Orders_Clean_Manikandan_M.csv` | Cleaned orders dataset |
| `QuickBite_SQL_Manikandan_M.sql` | SQL analysis queries |
| `QuickBite_SQL_Outputs_Manikandan_M.txt` | SQL query outputs |
| `QuickBite_Process_Report_Manikandan_M.pdf` | Final process report |
| `quickbite_operational_charts.png` | Operational analysis visualizations |
| `quickbite_cohort_retention.png` | Customer cohort retention chart |
| `QuickBite_Walkthrough_Manikandan_M.mp4` | Project walkthrough video |
| `p2_*.csv` | Original source datasets |
| `p2_schema.sql` | Source database schema |
| `p2_starter.ipynb` | Starter notebook |

## Business Recommendations

- Investigate Chennai's fulfillment and restaurant preparation bottlenecks to reduce cancellations.
- Protect on-time delivery performance, particularly for first-time customers.
- Review coupon targeting and post-promotion retention before increasing promotional spending.
- Monitor delivery performance across cities, time periods, and delivery methods.

## Author

**Manikandan M.**
B.Tech – Artificial Intelligence and Data Science

GitHub: [mani-538](https://github.com/mani-538)

---

*Completed as part of the LogicByte Data Analytics Internship – Batch 011.*
