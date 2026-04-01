use projectdb;
CREATE TABLE User (
    user_id INT PRIMARY KEY,
    name VARCHAR(100),
    address VARCHAR(200),
    phone VARCHAR(15),
    email VARCHAR(100),
    user_type VARCHAR(20) -- residential/commercial
);

use projectdb;
select * from User;
use projectdb;
CREATE TABLE Waste_Type (
    waste_type_id INT PRIMARY KEY,
    type_name VARCHAR(50),
    description VARCHAR(200)
);
CREATE TABLE Waste_Bin (
    bin_id INT PRIMARY KEY,
    location VARCHAR(200),
    capacity_kg INT,
    waste_type_id INT,
    FOREIGN KEY (waste_type_id) REFERENCES Waste_Type(waste_type_id)
);
CREATE TABLE Vehicle (
    vehicle_id INT PRIMARY KEY,
    vehicle_number VARCHAR(20),
    capacity_kg INT,
    driver_name VARCHAR(100)
);
 CREATE TABLE Worker (
    worker_id INT PRIMARY KEY,
    name VARCHAR(100),
    role VARCHAR(50),
    phone VARCHAR(15)
);

CREATE TABLE Collection_Schedule (
    schedule_id INT PRIMARY KEY,
    bin_id INT,
    vehicle_id INT,
    collection_date DATE,
    FOREIGN KEY (bin_id) REFERENCES Waste_Bin(bin_id),
    FOREIGN KEY (vehicle_id) REFERENCES Vehicle(vehicle_id));
   
   CREATE TABLE Waste_Collection (
    collection_id INT PRIMARY KEY,
    schedule_id INT,
    collected_weight_kg INT,
    collection_status VARCHAR(20),
    FOREIGN KEY (schedule_id) REFERENCES Collection_Schedule(schedule_id)
);
use projectdb;
SELECT collection_status, COUNT(*) AS total_collections
FROM Waste_Collection
GROUP BY collection_status;