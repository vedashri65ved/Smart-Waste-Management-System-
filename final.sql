use projectdb;
select * from User;
select * from Waste_Type;
select * from Waste_Bin ;
select * from Vehicle;
 select * from Worker;
select * from  Collection_Schedule;
select * from Waste_Collection;

-- Overall Waste Collection Performance
use projectdb;
SELECT collection_status, COUNT(*) AS total_collections
FROM Waste_Collection
GROUP BY collection_status;

-- How much waste has been successfully collected?
SELECT SUM(collected_weight_kg) AS total_waste_collected
FROM Waste_Collection
WHERE collection_status = 'Completed';

-- Which waste type generates the most waste?
SELECT wt.type_name, SUM(wc.collected_weight_kg) AS total_weight
FROM Waste_Collection wc
JOIN Collection_Schedule cs 
ON wc.schedule_id = cs.schedule_id
JOIN Waste_Bin wb
 ON cs.bin_id = wb.bin_id
JOIN Waste_Type wt 
ON wb.waste_type_id = wt.waste_type_id
WHERE wc.collection_status = 'Completed'
GROUP BY wt.type_name
ORDER BY total_weight DESC;

-- Which locations have the most “Not Completed” collections?
SELECT wb.location, COUNT(*) AS failed_collections
FROM Waste_Collection wc
JOIN Collection_Schedule cs ON wc.schedule_id = cs.schedule_id
JOIN Waste_Bin wb ON cs.bin_id = wb.bin_id
WHERE wc.collection_status = 'Not Completed'
GROUP BY wb.location
ORDER BY failed_collections DESC;
 
 -- Which vehicles handle the most waste?
 SELECT v.vehicle_number, SUM(wc.collected_weight_kg) AS total_collected
FROM Waste_Collection wc
JOIN Collection_Schedule cs ON wc.schedule_id = cs.schedule_id
JOIN Vehicle v ON cs.vehicle_id = v.vehicle_id
WHERE wc.collection_status = 'Completed'
GROUP BY v.vehicle_number
ORDER BY total_collected DESC;

-- How much waste is collected per day?
SELECT cs.collection_date, SUM(wc.collected_weight_kg) AS daily_total
FROM Waste_Collection wc
JOIN Collection_Schedule cs ON wc.schedule_id = cs.schedule_id
WHERE wc.collection_status = 'Completed'
GROUP BY cs.collection_date
ORDER BY cs.collection_date;

-- Which bins are close to full capacity?
SELECT wb.location, wb.capacity_kg, wc.collected_weight_kg,
ROUND((wc.collected_weight_kg * 100.0) / wb.capacity_kg, 2) AS utilization_percent
FROM Waste_Collection wc
JOIN Collection_Schedule cs ON wc.schedule_id = cs.schedule_id
JOIN Waste_Bin wb ON cs.bin_id = wb.bin_id
WHERE wc.collection_status = 'Completed'
ORDER BY utilization_percent DESC;

-- Which vehicle performs the best?
SELECT v.vehicle_number,
       SUM(wc.collected_weight_kg) AS total_collected,
       RANK() OVER (ORDER BY SUM(wc.collected_weight_kg) DESC) AS vehicle_rank
FROM Vehicle v
JOIN Collection_Schedule cs ON v.vehicle_id = cs.vehicle_id
JOIN Waste_Collection wc ON cs.schedule_id = wc.schedule_id
WHERE wc.collection_status = 'Completed'
GROUP BY v.vehicle_number;

-- Which bins consistently collect low waste?
SELECT wb.location,
AVG(wc.collected_weight_kg) AS avg_waste
FROM Waste_Collection wc
JOIN Collection_Schedule cs ON wc.schedule_id = cs.schedule_id
JOIN Waste_Bin wb ON cs.bin_id = wb.bin_id
WHERE wc.collection_status='Completed'
GROUP BY wb.location
HAVING avg_waste < 80;

-- Which vehicles frequently collect near maximum capacity?
SELECT v.vehicle_number,
COUNT(*) AS high_load_trips
FROM Waste_Collection wc
JOIN Collection_Schedule cs ON wc.schedule_id = cs.schedule_id
JOIN Vehicle v ON cs.vehicle_id = v.vehicle_id
WHERE wc.collected_weight_kg > (v.capacity_kg * 0.8)
GROUP BY v.vehicle_number
ORDER BY high_load_trips DESC;

-- Which sectors generate the most waste?
SELECT wb.location,
       SUM(wc.collected_weight_kg) AS total_waste,
       RANK() OVER (ORDER BY SUM(wc.collected_weight_kg) DESC) AS waste_rank
FROM Waste_Collection wc
JOIN Collection_Schedule cs ON wc.schedule_id = cs.schedule_id
JOIN Waste_Bin wb ON cs.bin_id = wb.bin_id
WHERE wc.collection_status = 'Completed'
GROUP BY wb.location;

-- Which waste types contribute most?
SELECT wt.type_name,
       SUM(wc.collected_weight_kg) AS total_waste,
       DENSE_RANK() OVER (ORDER BY SUM(wc.collected_weight_kg) DESC) AS waste_type_rank
FROM Waste_Collection wc
JOIN Collection_Schedule cs ON wc.schedule_id = cs.schedule_id
JOIN Waste_Bin wb ON cs.bin_id = wb.bin_id
JOIN Waste_Type wt ON wb.waste_type_id = wt.waste_type_id
WHERE wc.collection_status = 'Completed'
GROUP BY wt.type_name;

-- Which vehicles have the highest success rate?
SELECT v.vehicle_number,
ROUND(
(SUM(CASE WHEN wc.collection_status='Completed' THEN 1 ELSE 0 END) * 100.0)
/ COUNT(wc.collection_id), 2) AS success_rate
FROM Vehicle v
JOIN Collection_Schedule cs ON v.vehicle_id = cs.vehicle_id
JOIN Waste_Collection wc ON cs.schedule_id = wc.schedule_id
GROUP BY v.vehicle_number
ORDER BY success_rate DESC;
