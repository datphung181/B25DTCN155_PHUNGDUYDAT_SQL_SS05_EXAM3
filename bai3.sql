CREATE DATABASE Driver_Management;
USE Driver_Management;

CREATE TABLE Drivers (
    driver_id INT PRIMARY KEY AUTO_INCREMENT,
    driver_name VARCHAR(100) NOT NULL,
    status VARCHAR(20) NOT NULL,
    trust_score INT,
    distance_km FLOAT,
    last_active DATETIME DEFAULT CURRENT_TIMESTAMP
);

INSERT INTO Drivers (driver_name, status, trust_score, distance_km)
VALUES 
('Phung Duy Dat', 'BUSY', 15, 1.3),
('Phung Duy Haha', 'AVAILABLE', 90, 1.5),
('Phung Duy Kiki', 'AVAILABLE', 80, 1.7), 
('Phung Duy Huhu', 'BUSY', 94, 0.6),      
('Phung Duy Hehe', 'AVAILABLE', 55, 0.8), 
('Phung Duy Kaka', 'AVAILABLE', 88, 2.0);

SELECT driver_name, status, trust_score, distance_km
FROM Drivers
WHERE status = 'AVAILABLE'
  AND trust_score >= 80
ORDER BY 
    distance_km ASC,
    trust_score DESC;