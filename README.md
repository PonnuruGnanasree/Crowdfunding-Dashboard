# 🚀 Kickstarter Crowdfunding Campaign Analysis (End-to-End Project)
---

## 📌 Project Overview

This project is an end-to-end Crowdfunding Analytics project built using Excel, SQL (PostgreSQL), Power BI, and Tableau.

Analyzed about 366,000 Kickstarter projects (2009–2019) to understand which campaigns succeed, how much money they raise, and how goal size, category, location, and staff picks affect success.

![Power BI Dashboard](images/powerbi_dashboard.png)

---

## 🎯 Business Problem

Many crowdfunding projects fail because of:

* Unrealistic funding goals
* Poor planning
* Lack of visibility

This project answers: **What makes a Kickstarter campaign successful, and how much do successful projects raise?**

---

## 🛠️ Tools & Technologies

* **Excel** → Data Cleaning & Excel Dashboard
* **PostgreSQL** → KPI Queries (Joins, Aggregations, FILTER, CTEs, Window Functions)
* **Power BI** → Interactive Dashboard & Data Modeling
* **Tableau** → Visual Analytics
* **PDF Presentation** → Final Presentation

---

## 📂 Dataset

Kickstarter campaign data in 4 related tables:

* **project** → name, status, goal, amount pledged, backers, dates, staff pick
* **category** → category name (Product Design, Music, Games, etc.)
* **creator** → project creator
* **location** → city, state, and country

Tables are joined using `category_id`, `creator_id`, and `location_id`.

---

## 📊 Key Numbers

* 📁 Total Projects: **365,892**
* ✅ Successful Projects: **140,313 (38.35%)**
* 💰 Amount Raised by Successful Projects: **$3.48 Billion**
* 👥 Number of Backers: **39.97 Million**
* ⏱️ Average Days to Success: **80 days**

---

## 📌 KPIs

1️⃣ **Projects by Outcome** → 51.4% failed, 38.4% successful, 8.9% canceled, the rest live or suspended

2️⃣ **Projects by Location** → USA has **76%** of all projects. Top cities: Los Angeles, New York, London, Chicago, San Francisco

3️⃣ **Projects by Category** → Product Design (22,277), Tabletop Games (15,618), and Music (15,194) have the most projects

4️⃣ **Projects by Year** → peaked in **2014–2015** (about 59K projects a year)

5️⃣ **Amount Raised & Backers** → successful projects raised **$3.48B** from **39.97M** backers (about 285 backers per project)

6️⃣ **Top Projects** → most backers: *Exploding Kittens* (219,382). Most money: *Pebble Time* smartwatch ($20.3M)

7️⃣ **Success % by Goal Range**:

| Goal | Success % |
|---|---|
| Under 1K | 55.3% |
| 1K – 10K | 43.4% |
| 10K – 50K | 31.2% |
| 50K – 100K | 18.7% |
| 100K+ | 11.0% |

---

## 📈 Key Insights

* **Smaller goals succeed more often**: projects under 1K succeed **55%** of the time, compared with just **11%** for goals of 100K+
* **Staff picks make a huge difference**: staff-picked projects succeed **78%** of the time (vs 34%) and get about **7× more backers** (559 vs 74 on average)
* **Most projects fail**: only about 4 in 10 campaigns reach their goal
* **Arts categories have the best success rates**: Anthologies, Dance, Indie Rock, and Country & Folk all succeed more than 63% of the time
* **Success rate dropped in 2014–2015** (about 32%) when the number of projects peaked, then recovered to 44% by 2018
* **A few projects raise huge amounts**: 334 projects raised over $1 million each

---

## 📊 Dashboards

### 🔹 Power BI
![Power BI Dashboard](images/powerbi_dashboard.png)

**Filters (Slicers):** Country, Year

---

## 📁 Project Structure

```
Crowdfunding-Dashboard/
│
├── 00_Datasets/             → Dataset details + sample data
├── 01_SQL/                  → PostgreSQL queries
├── 02_Excel_Dashboard/      → Excel dashboard
├── 03_PowerBI_Dashboard/    → Power BI dashboard
├── 04_Tableau_Dashboard/    → Tableau dashboard
├── 05_Presentation/         → Final presentation (PDF)
├── images/                  → Dashboard screenshots
└── README.md
```

---

## 🚀 How to Run the Project

1. Load the project, category, creator, and location tables into PostgreSQL
2. Run `01_SQL/crowdfunding.sql`
3. Open the dashboards:
   * Excel → `02_Excel_Dashboard`
   * Power BI → `03_PowerBI_Dashboard`
   * Tableau → `04_Tableau_Dashboard`

---

## ⭐ Conclusion

This project shows how crowdfunding data can be turned into clear insights using Excel, SQL, Power BI, and Tableau. The biggest learning: **realistic goals and visibility (like being a staff pick) are the strongest drivers of campaign success.**
