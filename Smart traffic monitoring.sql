CREATE DATABASE SmartTrafficDB;
USE SmartTrafficDB;

CREATE TABLE Locations (
    location_id INT PRIMARY KEY AUTO_INCREMENT,
    location_name VARCHAR(100),
    latitude DECIMAL(10,6),
    longitude DECIMAL(10,6)
);

CREATE TABLE Sensors (
    sensor_id INT PRIMARY KEY AUTO_INCREMENT,
    sensor_type VARCHAR(50),
    location_id INT,
    status VARCHAR(20),
    installed_date DATE,
    FOREIGN KEY (location_id) REFERENCES Locations(location_id)
);

CREATE TABLE VehicleLogs (
    log_id INT PRIMARY KEY AUTO_INCREMENT,
    sensor_id INT,
    vehicle_type VARCHAR(50),
    speed INT,
    timestamp DATETIME,
    FOREIGN KEY (sensor_id) REFERENCES Sensors(sensor_id)
);

CREATE TABLE TrafficSignals (
    signal_id INT PRIMARY KEY AUTO_INCREMENT,
    location_id INT,
    current_state VARCHAR(10),   -- Red/Yellow/Green
    last_changed DATETIME,
    FOREIGN KEY (location_id) REFERENCES Locations(location_id)
);

-- 1. List all active sensors in the system.
SELECT * FROM Sensors
WHERE status = 'Active';

-- 2. Show all locations where sensors are installed.
SELECT L.location_name, S.sensor_type
FROM Locations L
JOIN Sensors S ON L.location_id = S.location_id;

-- 3. Find vehicles exceeding the speed limit of 70 km/h.
SELECT vehicle_type, speed, timestamp
FROM VehicleLogs
WHERE speed > 70;

-- 4.Count total vehicles detected by each sensor.
SELECT sensor_id, COUNT(*) AS total_vehicles
FROM VehicleLogs
GROUP BY sensor_id;

-- 5.Show the total number of sensors installed at each location.
SELECT L.location_name, COUNT(S.sensor_id) AS total_sensors
FROM Locations L
JOIN Sensors S ON L.location_id = S.location_id
GROUP BY L.location_name;



-- 6.Show current traffic signal state for each location.
SELECT L.location_name, T.current_state
FROM TrafficSignals T
JOIN Locations L ON T.location_id = L.location_id;

-- 7.Find the highest speed recorded in the system.
SELECT MAX(speed) AS highest_speed
FROM VehicleLogs;

-- 8.Find the most common vehicle type detected.
SELECT vehicle_type, COUNT(*) AS count
FROM VehicleLogs
GROUP BY vehicle_type
ORDER BY count DESC
LIMIT 1;


-- 9.List sensors that have not recorded any vehicle logs.
SELECT S.sensor_id, S.sensor_type
FROM Sensors S
LEFT JOIN VehicleLogs V ON S.sensor_id = V.sensor_id
WHERE V.sensor_id IS NULL;

-- 10.Display sensors installed after January 2023.
SELECT sensor_id, sensor_type, installed_date
FROM Sensors
WHERE installed_date > '2023-01-01';

-- 11.Show sensors along with their locations & status.
SELECT S.sensor_id, S.sensor_type, S.status, L.location_name
FROM Sensors S
JOIN Locations L ON S.location_id = L.location_id;

-- 12.Find number of vehicles detected per vehicle type.
SELECT vehicle_type, COUNT(*) AS count
FROM VehicleLogs
GROUP BY vehicle_type;
 
-- 13.Show all inactive or faulty sensors.
SELECT *
FROM Sensors
WHERE status = 'Inactive';

-- 14.Show the latest signal state at each traffic signal.
SELECT L.location_name, T.current_state, T.last_changed
FROM TrafficSignals T
JOIN Locations L ON T.location_id = L.location_id
ORDER BY T.last_changed DESC;

-- 15.Show the most recently detected vehicle. 
SELECT *
FROM VehicleLogs
ORDER BY timestamp DESC
LIMIT 1;



