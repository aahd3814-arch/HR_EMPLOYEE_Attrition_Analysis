# HR Employee Attrition & Performance Analysis

## Project Overview
An end-to-end HR Analytics project analyzing employee attrition patterns, compensation gaps, overtime impact, and job satisfaction across **1,470 employees**. The goal is to uncover the primary drivers behind employee turnover and provide actionable recommendations to improve retention.

---

## Tech Stack & Workflow
- **SQL (MySQL / phpMyAdmin):** Database setup, data validation, and exploratory KPI queries (`hr_analysis_queries.sql`).
- **Microsoft Excel:** Cross-checking SQL metrics using Pivot Tables and data formatting.
- **Power BI & DAX:** Data modeling, custom DAX measures (`Total Employees`, `Attrition Count`, `Attrition Rate`, `Avg Monthly Income`), and an interactive two-page report.

---

## Key Metrics (KPIs)
- **Total Employees:** 1,470
- **Attrition Count:** 237
- **Overall Attrition Rate:** 16.12%
- **Average Monthly Income:** $6.50K

---

## Key Insights & Findings
1. **OverTime Impact:** Employees working overtime experience a dramatically higher attrition rate (**~30.5%**) compared to those who do not (**~10.4%**).
2. **Department & Job Role Trends:** **Sales** and **Research & Development** account for the highest volume of departures, with **Sales Representatives** and **Laboratory Technicians** showing the highest attrition rates among job roles.
3. **Compensation Gap:** Employees who left the company had a noticeably lower average monthly income compared to retained employees, highlighting compensation as a major retention factor.
4. **Early-Tenure Turnover:** Attrition is heavily concentrated among newer employees in their first 1–2 years at the company.

---

## Dashboard Preview

### 1. HR Employee Attrition Overview
<img width="1165" height="727" alt="Overview png" src="https://github.com/user-attachments/assets/ca84d9f1-5cff-4836-ae7d-6afabe3ef754" />


### 2. Compensation & Demographics
<img width="1156" height="738" alt="Compensation Demographics png" src="https://github.com/user-attachments/assets/d7d5acd8-8edb-42e9-9d70-e23584778eae" />

---

## Actionable Recommendations
- **Workload & OverTime Management:** Redistribute tasks in high-attrition teams and introduce compensation or time-off policies for frequent overtime.
- **Compensation Review:** Benchmark salaries for entry-level and high-turnover roles such as Sales Representatives and Laboratory Technicians.
- **Onboarding & Early Retention:** Strengthen mentorship and check-in programs during employees' first two years to reduce early turnover.

---

## Repository Structure
- `hr.csv` — Raw dataset (IBM HR Analytics Employee Attrition & Performance).
- `hr_analysis_queries.sql` — SQL scripts used for KPI calculation and segmentation.
- `HR_Employee_Attrition.pbix` — Interactive Power BI Desktop report.
- `images/` — Dashboard screenshots.
-
