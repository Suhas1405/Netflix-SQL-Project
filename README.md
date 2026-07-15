# 🎬 Netflix SQL Data Analysis Project

## 📌 Project Overview

This project analyzes the **Netflix Movies and TV Shows** dataset using **MySQL** to extract meaningful business insights. The project covers data exploration, data cleaning, and business analysis using intermediate and advanced SQL concepts.

The objective is to demonstrate practical SQL skills by solving real-world business problems using aggregation, window functions, Common Table Expressions (CTEs), and analytical queries.

---

# 🎯 Objectives

- Explore and understand the Netflix dataset.
- Clean and validate the data before analysis.
- Analyze content distribution across countries, genres, and directors.
- Identify trends in Netflix's content library.
- Perform advanced analytical queries using Window Functions and CTEs.
- Build a SQL-based KPI dashboard.

---

# 🛠️ Tools Used

- MySQL 8.0
- MySQL Workbench
- Git & GitHub

---

# 📂 Dataset

**Dataset:** Netflix Movies and TV Shows

**Source:** https://www.kaggle.com/datasets/shivamb/netflix-shows

---

# 🗂️ Table Schema

```sql
CREATE TABLE netflix (
    show_id VARCHAR(10),
    type VARCHAR(20),
    title VARCHAR(255),
    director VARCHAR(255),
    cast TEXT,
    country VARCHAR(255),
    date_added VARCHAR(50),
    release_year INT,
    rating VARCHAR(20),
    duration VARCHAR(20),
    listed_in VARCHAR(255),
    description TEXT
);
```

---

# 🧹 Data Cleaning

The following data cleaning and validation steps were performed before the analysis:

- Explored the dataset using `SELECT`, `DESCRIBE`, and `COUNT()` statements.
- Examined unique values in important columns such as `type`, `rating`, and `country`.
- Corrected records where movie durations were incorrectly stored in the `rating` column.
- Checked all columns for missing (`NULL`) values.
- Checked for duplicate titles to identify potential duplicate records.
- Used MySQL Safe Update mode while performing data corrections to prevent accidental updates.

---

# 📊 Business Questions Solved

1. Which are the Top 10 countries producing Netflix content?
2. Which are the Top 10 genres available on Netflix?
3. How has Netflix's content library grown over the years?
4. Which directors have released at least 5 titles on Netflix?
5. Which month has the highest number of content additions?
6. Rank the Top 10 directors based on the number of titles using `DENSE_RANK()`.
7. Find the longest movie released in each year using `ROW_NUMBER()`.
8. Calculate the Year-over-Year (YoY) growth of Netflix content using `LAG()`.
9. For each content rating, identify the country contributing the highest number of titles using `PARTITION BY`.
10. Build a Netflix KPI Dashboard using SQL.

---

# 💡 Key Insights

- Movies constitute the majority of the Netflix catalog.
- The United States contributes the highest number of titles.
- Netflix experienced rapid growth in content additions after 2015.
- TV-MA is the most common content rating on the platform.
- Some directors have consistently contributed multiple titles to Netflix.
- SQL Window Functions provide an efficient way to perform ranking and trend analysis.
- A single SQL query can generate business KPIs suitable for dashboards.

---

# 🧠 SQL Concepts Used

### Basic SQL

- SELECT
- WHERE
- GROUP BY
- HAVING
- ORDER BY
- LIMIT

### Aggregate Functions

- COUNT()
- SUM()
- AVG()
- MAX()

### String Functions

- TRIM()
- REPLACE()

### Date Functions

- STR_TO_DATE()
- MONTHNAME()

### Advanced SQL

- Common Table Expressions (CTEs)
- CASE WHEN
- ROW_NUMBER()
- DENSE_RANK()
- LAG()
- PARTITION BY
- Window Functions

---

# 🚀 How to Run

1. Clone this repository.
2. Open MySQL Workbench.
3. Create a new database.
4. Execute the `create_database.sql` script to create the table.
5. Import the `netflix_titles.csv` dataset.
6. Run `data_cleaning.sql`.
7. Run `exploratory_data_analysis.sql`.
8. Execute `business_solutions.sql` to perform the analysis.

---

# 📈 Future Improvements

- Normalize multi-value columns such as `country`, `director`, and `listed_in`.
- Create interactive dashboards using Power BI or Tableau.
- Perform genre-wise and country-wise trend analysis.
- Optimize queries for larger datasets.

---

# 👨‍💻 Author

**Suhas Gondukupe**

If you found this project useful, consider giving the repository a ⭐.
