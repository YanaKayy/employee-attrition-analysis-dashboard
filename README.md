# Employee Attrition Analysis Dashboard

## Overview

This project analyses employee attrition patterns to identify the key drivers of workforce turnover across departments, salary groups, job roles, and employee tenure.

The dashboard was created as a portfolio project to simulate a real-world HR analytics and workforce retention use case.

## Business Problem

High employee attrition can lead to increased recruitment costs, loss of productivity, and operational disruption.

This project focuses on identifying:

- Which employee groups are most likely to leave
- Which departments experience the highest turnover
- Whether compensation impacts attrition
- How employee tenure affects retention

## Tools Used

- SQL / BigQuery
- Tableau
- CSV / Excel

## Dataset

The dataset includes employee-level HR information such as:

- Department
- Job Role
- Salary Group
- Years at Company
- Attrition Status
- Gender
- Employee Count

## Key Insights

- Overall attrition rate is **16.1%**
- Employees with **1–3 years tenure** show the highest attrition
- Employees in the **lowest salary band** account for over **50% of total attrition**
- **R&D department** experiences the highest turnover
- Attrition decreases significantly as employee tenure increases

## Dashboard Views

The Tableau dashboard includes:

- Attrition Overview KPIs
- Attrition by Job Role
- Attrition by Department
- Attrition by Salary Group
- Attrition by Experience Group
- Tenure vs Attrition Trend
- Gender Attrition Analysis

## Dashboard Preview

![Dashboard Preview](images/dashboard_preview.png)

## Tableau Dashboard

[View Interactive Tableau Dashboard](https://public.tableau.com/views/HRAnalyticDashboard_17793575028460/Dashboard1)

## Business Impact

This dashboard helps HR teams and business leaders:

- Identify high-risk employee groups
- Understand drivers of employee turnover
- Improve workforce retention strategies
- Support data-driven HR decision making

## Files Included

- `data/hr_attrition_dataset.csv` – source dataset
- `images/dashboard_preview.png` – dashboard screenshot
- `sql/attrition_analysis.sql` – BigQuery analysis queries

## Project Outcome

This project demonstrates the ability to:

- Analyse HR and workforce data using SQL
- Build interactive Tableau dashboards
- Translate business problems into measurable KPIs
- Present insights for executive-level decision making
