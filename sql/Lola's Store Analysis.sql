-- Top selling categories by day and time block --
SELECT 
    date,
    "Time Block",
    category,
    COUNT(*) AS sales_count
FROM lolas_store
GROUP BY 
    date,
    "Time Block",
    category
ORDER BY 
    category DESC;

-- Sales distribution by caategory --
SELECT 
    category,
    COUNT(*) AS sales_count
FROM lolas_store
GROUP BY category
ORDER BY sales_count DESC;

-- Peak Shopping Days --
SELECT 
    date,
    COUNT(*) AS total_visits
FROM lolas_store
GROUP BY date
ORDER BY 
    CAST(date AS DATE),
    total_visits DESC;

-- Peak Shopping Hours --
SELECT "Time Block", COUNT (*) AS total_visits
FROM lolas_store ls 
GROUP BY "Time Block"
ORDER BY total_visits DESC;