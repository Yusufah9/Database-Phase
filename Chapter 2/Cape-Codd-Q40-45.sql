USE cape_codd;

-- 2.40 
SELECT SKU, SKU_Description, WAREHOUSE.WarehouseID, WarehouseCity, WarehouseState
FROM INVENTORY, WAREHOUSE
WHERE INVENTORY.WarehouseID = WAREHOUSE.WarehouseID
  AND (WarehouseCity = 'Atlanta'
   OR WarehouseCity = 'Bangor'
   OR WarehouseCity = 'Chicago');

-- 2.41 
SELECT SKU, SKU_Description, WAREHOUSE.WarehouseID, WarehouseCity, WarehouseState
FROM INVENTORY, WAREHOUSE
WHERE INVENTORY.WarehouseID = WAREHOUSE.WarehouseID
  AND WarehouseCity IN ('Atlanta', 'Bangor', 'Chicago');

-- 2.42 
SELECT SKU, SKU_Description, WAREHOUSE.WarehouseID, WarehouseCity, WarehouseState
FROM INVENTORY, WAREHOUSE
WHERE INVENTORY.WarehouseID = WAREHOUSE.WarehouseID
  AND NOT (WarehouseCity = 'Atlanta'
        OR WarehouseCity = 'Bangor'
        OR WarehouseCity = 'Chicago');

-- 2.43 
SELECT SKU, SKU_Description, WAREHOUSE.WarehouseID, WarehouseCity, WarehouseState
FROM INVENTORY, WAREHOUSE
WHERE INVENTORY.WarehouseID = WAREHOUSE.WarehouseID
  AND WarehouseCity NOT IN ('Atlanta', 'Bangor', 'Chicago');

-- 2.44 
SELECT CONCAT(SKU_Description, ' is located in ', WarehouseCity) AS ItemLocation
FROM INVENTORY, WAREHOUSE
WHERE INVENTORY.WarehouseID = WAREHOUSE.WarehouseID;

-- 2.45 
SELECT SKU, SKU_Description, WarehouseID
FROM INVENTORY
WHERE WarehouseID IN
    (SELECT WarehouseID
     FROM WAREHOUSE
     WHERE Manager = 'Lucille Smith');

-- 2.46 
SELECT SKU, SKU_Description, INVENTORY.WarehouseID
FROM INVENTORY, WAREHOUSE
WHERE INVENTORY.WarehouseID = WAREHOUSE.WarehouseID
  AND Manager = 'Lucille Smith';

-- 2.47 
SELECT SKU, SKU_Description, INVENTORY.WarehouseID
FROM INVENTORY JOIN WAREHOUSE
  ON INVENTORY.WarehouseID = WAREHOUSE.WarehouseID
WHERE Manager = 'Lucille Smith';

-- 2.48 
SELECT WarehouseID, AVG(QuantityOnHand)
FROM INVENTORY
WHERE WarehouseID IN
    (SELECT WarehouseID
     FROM WAREHOUSE
     WHERE Manager = 'Lucille Smith')
GROUP BY WarehouseID;

-- 2.49 
SELECT INVENTORY.WarehouseID, AVG(QuantityOnHand)
FROM INVENTORY, WAREHOUSE
WHERE INVENTORY.WarehouseID = WAREHOUSE.WarehouseID
  AND Manager = 'Lucille Smith'
GROUP BY INVENTORY.WarehouseID;

-- 2.50 
SELECT INVENTORY.WarehouseID, AVG(QuantityOnHand)
FROM INVENTORY JOIN WAREHOUSE
  ON INVENTORY.WarehouseID = WAREHOUSE.WarehouseID
WHERE Manager = 'Lucille Smith'
GROUP BY INVENTORY.WarehouseID;

-- 2.51 
SELECT WAREHOUSE.WarehouseID, WarehouseCity, WarehouseState, Manager, SKU, SKU_Description, QuantityOnHand
FROM WAREHOUSE JOIN INVENTORY
  ON WAREHOUSE.WarehouseID = INVENTORY.WarehouseID
WHERE Manager = 'Lucille Smith';

-- 2.52 
SELECT WarehouseID, 
       SUM(QuantityOnOrder) AS TotalItemsOnOrder, 
       SUM(QuantityOnHand) AS TotalItemsOnHand
FROM INVENTORY
GROUP BY WarehouseID, QuantityOnOrder;

-- 2.53 
-- A subquery cannot be used here because the query only uses the INVENTORY table 
-- and does not need data from any other table. In addition, computing sums grouped 
-- by two columns requires the GROUP BY clause, which a subquery cannot do.

-- 2.54 
-- A subquery can only display columns from the table in the outer query, not 
-- from the table inside the subquery. 
-- A join combines tables together so you can display columns from both tables 
-- at the same time.

-- 2.55 
SELECT WAREHOUSE.WarehouseID, WarehouseCity, WarehouseState, Manager, SquareFeet,
       SKU, SKU_Description, QuantityOnHand, QuantityOnOrder
FROM WAREHOUSE LEFT JOIN INVENTORY
  ON WAREHOUSE.WarehouseID = INVENTORY.WarehouseID;
