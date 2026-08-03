-- Xom Data · Delivery performance by size class
-- Problem: https://xomdata.com/practice/medium-case-160
-- Solved: 2026-08-03

 WITH cte AS (
    SELECT
        vehicle_type,
        capacity_tons,
        COUNT(d.id) AS shipment_count,
        CASE
            WHEN capacity_tons >= 10 THEN 'Large Truck'
            WHEN capacity_tons >= 5 THEN 'Medium Truck'
            ELSE 'Small Truck'
        END AS size_class,
        (SELECT COUNT(d.id) AS delivered
        FROM shipments AS s 
        JOIN deliveries AS d ON s.id = d.shipment_id
        WHERE s.truck_id = t.id
            AND results = 'success') AS delivered
    FROM trucks AS t 
    JOIN shipments AS s ON t.id = s.truck_id
    JOIN deliveries AS d ON s.id = d.shipment_id
    GROUP BY vehicle_type
 )

SELECT
    vehicle_type,
    capacity_tons,
    shipment_count,
    size_class,
    delivered,
    ROUND((delivered * 100.0 / shipment_count), 2) AS delivery_rate,
    RANK() OVER (PARTITION BY size_class ORDER BY (delivered * 100.0 / shipment_count) DESC) AS rank_in_size
FROM cte
ORDER BY size_class, rank_in_size, vehicle_type ASC
