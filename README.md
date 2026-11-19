# Lola's African Store: February 2025 Sales Analysis (SQL)

I used to work at Lola's African Store, a small family-run shop, so I saw the rushes, the slow hours, and the shelves that emptied too fast. For this project I took one month of the store's point-of-sale data and used SQL to answer the questions the owner actually cared about: **what sells, when people come in, and how to staff and stock for it.**

## The data
- **Source:** point-of-sale export for **February 2025** (Excel)
- **Size:** **588 sales line items** across **23 open days**, about **$7,565 in net sales**
- **Fields:** date, time, time block, category, item, quantity, price point, gross and net sales

## Questions I answered
1. Which product categories sell the most?
2. Which days and time blocks are busiest?
3. Which categories lead in each day and time block?
4. What should the store change about staffing and inventory?

## Key findings
| Finding | Number |
|---|---|
| **Grocery dominates** | **72%** of line items (425 of 588) and **66%** of net sales |
| Next biggest categories | Beauty products (13% of items) and clothing (~10% of net sales) |
| **Lunch rush** | **12–2 PM** is the busiest block: **27%** of all transactions and the most revenue (~$1,840) |
| Second wave | **4–8 PM** brings another 40% of transactions, from the after-work crowd |
| **Busiest days** | **Fridays** (~36 transactions/day) and **Saturdays** (~30/day). Wednesdays are slowest (~16/day) |
| Top-selling items | Frozen foods, Lola's packed seasonings and spices, drinks |

## What I recommended (and the store used)
- **Staffing:** have the most coverage from **12–2 PM** and on **Fridays and Saturdays**, and lighter coverage mid-week mornings.
- **Inventory:** restock **grocery staples, frozen foods, and drinks** before the Friday and Saturday rush so shelves aren't empty at peak.
- **Promotions:** use slower **Wednesday** and **morning** hours for deals on beauty and clothing to spread traffic beyond grocery.

The owner put the staffing and inventory recommendations in place, which improved purchasing decisions and cut down on inventory overflow.

## How I did it
1. **Cleaned the export in Excel:** standardized column names, converted date strings to real dates, grouped transaction times into 2-hour **time blocks**, and checked for missing or inconsistent entries.
2. **Loaded it into SQLite** (`database/LolasDB`, table `lolas_store`).
3. **Wrote the analysis in SQL** (`sql/Lola's Store Analysis.sql`): `GROUP BY` aggregations for category share, peak days, peak time blocks, and category × day × time block.

```sql
-- Peak shopping hours
SELECT "Time Block", COUNT(*) AS total_visits
FROM lolas_store
GROUP BY "Time Block"
ORDER BY total_visits DESC;
```

## Visualizations
Interactive charts: [view the dashboard](https://claude.ai/public/artifacts/e51a9d69-6e94-4598-97c6-ac50e829d66f)

## Repo layout
```
data/      Lola's African Data.xlsx       raw + cleaned February 2025 export
database/  LolasDB                         SQLite database
sql/       Lola's Store Analysis.sql       the analysis queries
```

## Tools
SQL (SQLite) · Excel

## What I'd do next
- Add a few more months of data to separate real patterns from one-month noise.
- Track revenue per labor hour by time block to put a dollar value on the staffing changes.
- Build a simple Power BI dashboard the owner can refresh each month.
