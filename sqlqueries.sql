-- Get all devices
SELECT * FROM devices;

-- Get all sensors of a specific device
SELECT * FROM sensors WHERE device_id = 1;

-- Get latest 10 readings
SELECT * FROM sensor_data ORDER BY timestamp DESC LIMIT 10;

-- Average reading value per sensor
SELECT sensor_id, AVG(value) AS avg_value FROM sensor_data GROUP BY sensor_id;

-- Count readings per day (using date function)
SELECT DATE(timestamp) AS day, COUNT(*) FROM sensor_data GROUP BY day;

-- Get devices with inactive status
SELECT * FROM devices WHERE status = 'Inactive';

-- Join sensors with their devices
SELECT s.sensor_id, s.sensor_type, d.device_name
FROM sensors s JOIN devices d ON s.device_id = d.device_id;

-- Readings for a specific time range (optimized with index)
EXPLAIN ANALYZE
SELECT * FROM sensor_data
WHERE timestamp BETWEEN NOW() - INTERVAL '3 days' AND NOW();

-- Create Indexes for Optimization
CREATE INDEX idx_sensor_id_timestamp ON sensor_data(sensor_id, timestamp);

-- Readings of a specific sensor_id (optimized with index)
EXPLAIN ANALYZE
SELECT * FROM sensor_data WHERE sensor_id = 2 ORDER BY timestamp DESC LIMIT 5;

-- Average sensor value per location
SELECT l.location_name, AVG(sd.value)
FROM sensor_data sd
JOIN sensors s ON sd.sensor_id = s.sensor_id
JOIN devices d ON s.device_id = d.device_id
JOIN locations l ON d.location_id = l.location_id
GROUP BY l.location_name;
