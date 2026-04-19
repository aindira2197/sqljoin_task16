SELECT p1.category, p1.prod_name, p1.price 
FROM products p1 
INNER JOIN (
    SELECT category, MAX(price) as max_price 
    FROM products 
    GROUP BY category
) p2 
ON p1.category = p2.category AND p1.price = p2.max_price 
ORDER BY p1.category 

UNION 

SELECT 'Umumiy' as category, 'Mahsulot nomi' as prod_name, SUM(p1.price) as price 
FROM products p1 
INNER JOIN (
    SELECT category, MAX(price) as max_price 
    FROM products 
    GROUP BY category
) p2 
ON p1.category = p2.category AND p1.price = p2.max_price 

SELECT p1.category, p1.prod_name, p1.price 
FROM products p1 
INNER JOIN (
    SELECT category, MAX(price) as max_price 
    FROM products 
    GROUP BY category
) p2 
ON p1.category = p2.category AND p1.price = p2.max_price 
WHERE p1.category NOT IN (
    SELECT p1.category 
    FROM products p1 
    INNER JOIN (
        SELECT category, MAX(price) as max_price 
        FROM products 
        GROUP BY category
    ) p2 
    ON p1.category = p2.category AND p1.price = p2.max_price 
    GROUP BY p1.category 
    HAVING COUNT(p1.prod_name) > 1
) 

UNION 

SELECT 'O`rtacha' as category, 'Mahsulot nomi' as prod_name, AVG(p1.price) as price 
FROM products p1 
INNER JOIN (
    SELECT category, MAX(price) as max_price 
    FROM products 
    GROUP BY category
) p2 
ON p1.category = p2.category AND p1.price = p2.max_price 

SELECT p1.category, p1.prod_name, p1.price 
FROM products p1 
INNER JOIN (
    SELECT category, MAX(price) as max_price 
    FROM products 
    GROUP BY category
) p2 
ON p1.category = p2.category AND p1.price = p2.max_price 
WHERE p1.category IN (
    SELECT p1.category 
    FROM products p1 
    INNER JOIN (
        SELECT category, MAX(price) as max_price 
        FROM products 
        GROUP BY category
    ) p2 
    ON p1.category = p2.category AND p1.price = p2.max_price 
    GROUP BY p1.category 
    HAVING COUNT(p1.prod_name) > 1
) 

UNION 

SELECT 'Eng arzon' as category, 'Mahsulot nomi' as prod_name, MIN(p1.price) as price 
FROM products p1 
INNER JOIN (
    SELECT category, MAX(price) as max_price 
    FROM products 
    GROUP BY category
) p2 
ON p1.category = p2.category AND p1.price = p2.max_price 

SELECT p1.category, p1.prod_name, p1.price 
FROM products p1 
INNER JOIN (
    SELECT category, MAX(price) as max_price 
    FROM products 
    GROUP BY category
) p2 
ON p1.category = p2.category AND p1.price = p2.max_price 
ORDER BY p1.category DESC