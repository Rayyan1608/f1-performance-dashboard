# Which drivers have the most race wins?
SELECT d.Forename, d.Surname, COUNT(*) AS Wins
FROM results r
JOIN drivers d 
	ON r.driverId = d.driverId
WHERE r.positionOrder = 1
GROUP BY d.DriverId, d.Forename, d.Surname
ORDER BY Wins DESC
LIMIT 15;

# Which constructors have scored the most points?
SELECT c.Name, SUM(r.points) AS Total_points
FROM results r
JOIN constructors c 
	ON r.constructorId = c.constructorId
GROUP BY c.constructorId, c.Name
ORDER BY Total_Points DESC
LIMIT 15;

# Which teams have the highest DNF rate?
SELECT c.Name,
       COUNT(*) AS Total_Entries,
       SUM(CASE WHEN r.position IS NULL THEN 1 ELSE 0 END) AS DNFS,
       ROUND(100 * SUM(CASE WHEN r.position IS NULL THEN 1 ELSE 0 END) / COUNT(*), 1) AS DNF_Rate
FROM results r
JOIN constructors c 
	ON r.constructorId = c.constructorId
GROUP BY c.constructorId, c.Name
HAVING COUNT(*) >= 300
ORDER BY DNF_Rate DESC
LIMIT 10;