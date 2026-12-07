-- W1 Total trips and total cost by membership type
SELECT members.membership, COUNT(*) AS total_trips, ROUND(SUM(trips.cost), 2) AS total_cost
FROM trips
JOIN members ON trips.member_id = members.member_id
GROUP BY members.membership
ORDER BY total_trips DESC;


-- W2 Members who have taken more than 10 trips
SELECT members.first_name, members.last_name, COUNT(*) AS total_trips
FROM members
JOIN trips ON members.member_id = trips.member_id
GROUP BY members.member_id, members.first_name, members.last_name
HAVING COUNT(*) > 10
ORDER BY total_trips DESC, members.last_name ASC;


-- W3 Trips longer than 60 minutes
SELECT trips.trip_id, members.last_name, stations.name AS station_name, trips.duration_mins
FROM trips
JOIN members ON trips.member_id = members.member_id
JOIN stations ON trips.start_station = stations.station_id
WHERE trips.duration_mins > 60
ORDER BY trips.duration_mins DESC;


-- W4 Trips starting in November 2026
SELECT stations.name AS station_name, COUNT(*) AS total_trips
FROM trips
JOIN stations ON trips.start_station = stations.station_id
WHERE trips.start_time >= '2026-11-01' AND trips.start_time < '2026-12-01'
GROUP BY stations.station_id, stations.name
HAVING COUNT(*) > 5
ORDER BY total_trips DESC, stations.name ASC;


-- W5 Members who spent more than £50 on electric bikes
SELECT members.last_name, ROUND(SUM(trips.cost), 2) AS total_spent
FROM members
JOIN trips ON members.member_id = trips.member_id
JOIN bikes ON trips.bike_id = bikes.bike_id
WHERE bikes.bike_type = 'electric'
GROUP BY members.member_id, members.last_name
HAVING SUM(trips.cost) > 50
ORDER BY total_spent DESC;
