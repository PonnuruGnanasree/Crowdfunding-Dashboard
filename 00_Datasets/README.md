# 📂 Dataset

Kickstarter campaign data in 4 related tables.

| File | Rows | What it contains |
|---|---|---|
| `project_sample.csv` | 5,000 (random sample) | Project name, status, goal, pledged, USD pledged, backers, dates, staff pick, country |
| `category.csv` | 169 | Category names |
| `creator.csv` | 334,841 | Project creators |
| `location.csv` | 23,252 | City, state and country of each location |

## 📥 Full dataset
The full `project` table has **365,892 rows** (about 120 MB), too large for GitHub.

The full data is inside the Excel dashboard file on Google Drive:

👉 [Crowdfunding_Dashboard.xlsx (Google Drive)](https://drive.google.com/file/d/1VHTwMUXLxOApNKECEJ1IbstK8e5j8E-l/view)

## How the tables connect
* `project.category_id` → `category.id`
* `project.creator_id` → `creator.id`
* `project.location_id` → `location.id`

## Notes
* `usd_pledged` is already converted to US dollars; `goal` is in the project's own currency
* `successfull_date` is `1970-01-01` for projects that were not successful
