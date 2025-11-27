CREATE TABLE distance_table As
SELECT CustomerId, Lng, Lat, Zip,
ST_DISTANCE_SPHERE(POINT(Lng,Lat), POINT(-71.10253,42.36224)) AS distance
FROM Customer JOIN Zips on PostalCode = Zip;


Create table Zip_distance1 AS 
SELECT Orders.*, distance_table.distance, distance_table.Zip 
FROM Orders 
LEFT JOIN distance_table 
ON Orders.CustomerId = distance_table.CustomerId;

DELETE FROM Zip_distance1
WHERE distance >100000;

SELECT Zip, Count(*) AS order_count
FROM Zip_distance1
Group By Zip, AVG(distance) AS avg_distance  
Order By order_count DESC 
LIMIT 3;

