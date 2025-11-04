INSERT INTO locations (location_name, latitude, longitude)
VALUES 
('Chennai', 13.0827, 80.2707),
('Bangalore', 12.9716, 77.5946),
('Hyderabad', 17.3850, 78.4867);

INSERT INTO devices (device_name, device_type, location_id, status)
VALUES
('Weather Station A', 'Weather', 1, 'Active'),
('Smart Meter B', 'Energy', 2, 'Active'),
('Soil Sensor C', 'Agriculture', 3, 'Inactive');

INSERT INTO sensors (device_id, sensor_type, unit)
VALUES
(1, 'Temperature', '°C'),
(1, 'Humidity', '%'),
(2, 'Voltage', 'V'),
(3, 'Moisture', '%');

INSERT INTO sensor_data (sensor_id, value, timestamp)
SELECT 
    (1 + floor(random()*4))::int,
    round(20 + random()*80, 2),
    NOW() - (random() * INTERVAL '7 days')
FROM generate_series(1, 100);
