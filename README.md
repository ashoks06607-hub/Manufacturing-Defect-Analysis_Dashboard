# Manufacturing Defect Analysis using SQL, Python, and Power BI

## Overview

This project analyzes a manufacturing dataset to identify factors associated with product defects and production quality. The analysis combines SQL for querying, Python for exploratory data analysis (EDA), and Power BI for dashboard development.

The objective was to understand defect patterns, evaluate production quality metrics, and present the findings through an interactive dashboard that supports business decision-making.

---

## Business Problem

Manufacturing companies generate large amounts of production data every day. Without proper analysis, identifying the factors contributing to product defects becomes difficult.

This project aims to answer questions such as:

- What percentage of products are defective?
- How does quality score differ between defective and non-defective products?
- Does maintenance activity influence product quality?
- Is supplier quality associated with product defects?
- Which production records require immediate attention?

---

## Objectives

- Analyze manufacturing data using SQL.
- Perform exploratory data analysis using Python.
- Build an interactive Power BI dashboard.
- Identify key factors associated with manufacturing defects.
- Present insights that can support production and quality teams.

---

## Dataset

The dataset contains **3,240 manufacturing records** with information related to production quality, maintenance, supplier quality, productivity, production cost, and defect status.

### Key Fields

- Quality Score
- Defect Rate
- Defect Status
- Maintenance Hours
- Supplier Quality
- Worker Productivity
- Production Cost

---

## Tools and Technologies

- SQL (MySQL)
- Python
- Pandas
- NumPy
- Matplotlib
- Seaborn
- Power BI

---

## Project Workflow

### 1. SQL Analysis

SQL was used to explore the dataset and answer business-related questions.

The analysis included:

- Overall defect percentage
- Defective vs non-defective product count
- Average production metrics
- Ranking products by defect rate
- Categorizing records using CASE statements
- Subqueries for identifying above-average defect rates

---

### 2. Python Exploratory Data Analysis

Python was used to understand the data before visualization.

The workflow included:

- Data inspection
- Missing value analysis
- Duplicate detection
- Summary statistics
- Distribution analysis
- Correlation analysis
- Outlier detection
- Visual exploration using charts

---

### 3. Power BI Dashboard

The dashboard summarizes the analysis using interactive visualizations.

Dashboard components include:

- Total Production Records
- Total Defective Records
- Defect Percentage
- Average Quality Score
- Average Production Cost
- Defective vs Non-Defective Distribution
- Average Quality Score by Defect Category
- Average Maintenance Hours by Defect Category
- Average Supplier Quality by Defect Category
- Top Production Records by Defect Rate

---

## Dashboard Preview

![Manufacturing Defect Analysis Dashboard](Images/Dashboard.png)

---

## Key Findings

The analysis revealed several important observations.

- Approximately **84.04%** of the production records were marked as defective.
- Defective products consistently showed lower average quality scores.
- Defective products required significantly higher maintenance hours than non-defective products.
- Supplier quality remained relatively similar across both categories, indicating that maintenance and production quality may have a greater influence on defects.
- The dashboard enables quick identification of production records with the highest defect rates.

---

## Business Recommendations

Based on the analysis:

- Improve quality control during production to reduce defect rates.
- Monitor equipment requiring frequent maintenance.
- Focus preventive maintenance efforts on production lines with higher defect rates.
- Continue evaluating supplier performance while prioritizing internal production quality improvements.
- Use dashboard insights to support operational monitoring and decision-making.

---

## Project Structure

```
Manufacturing-Defect-Analysis_Dashboard
│
├── Dataset
│   └── manufacturing_defect_dataset.csv
│
├── SQL
│   └── manufacturing_defect_analysis.sql
│
├── Python
│   └── Manufacturing_Defect_EDA.ipynb
│
├── Power BI
│   └── Manufacturing_Defect_Dashboard.pbix
│
├── Images
│   └── dashboard.png
│
├── README.md
└── LICENSE
```

---

## How to Run

### SQL

Import the dataset into MySQL and execute the SQL script.

### Python

Open the Jupyter Notebook and run the cells sequentially.

### Power BI

Open the `.pbix` file using Power BI Desktop to explore the dashboard.

---

## Future Improvements

Possible enhancements include:

- Time-series analysis of production performance.
- Predictive modeling for defect classification.
- Additional interactive dashboard filters.
- Integration with live manufacturing data.

---

## Author

**Ashok Kumar S**

LinkedIn: www.linkedin.com/in/ashok-s-7572b5364

GitHub: https://github.com/ashoks06607-hub