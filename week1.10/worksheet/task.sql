-- W1
SELECT membership_type, COUNT(*) AS total_trips, ROUND(SUM(cost), 2) AS total_cost
FROM trips
GROUP BY membership_type
ORDER BY total_trips DESC;

-- W2
SELECT first_name, last_name, COUNT(*) AS total_trips
FROM members
JOIN trips ON members.member_id = trips.member_id
GROUP BY members.member_id, first_name, last_name
HAVING COUNT(*) > 10
ORDER BY total_trips DESC, last_name ASC;

-- W3
SELECT trips.trip_id, members.last_name, stations.station_name, trips.duration
FROM trips
JOIN members ON trips.member_id = members.member_id
JOIN stations ON trips.start_station_id = stations.station_id
WHERE trips.duration > 60
ORDER BY trips.duration DESC;

-- W4
SELECT stations.station_name, COUNT(*) AS total_trips
FROM trips
JOIN stations ON trips.start_station_id = stations.station_id
WHERE trips.start_time >= '2026-11-01'
  AND trips.start_time < '2026-12-01'
GROUP BY stations.station_id, stations.station_name
HAVING COUNT(*) > 5
ORDER BY total_trips DESC, stations.station_name ASC;

-- W5
SELECT members.last_name, ROUND(SUM(trips.cost), 2) AS total_spent
FROM members
JOIN trips ON members.member_id = trips.member_id
JOIN bikes ON trips.bike_id = bikes.bike_id
WHERE bikes.bike_type = 'Electric'
GROUP BY members.member_id, members.last_name
HAVING SUM(trips.cost) > 50
ORDER BY total_spent DESC;