use projectdb;
CREATE TABLE User (
    user_id INT PRIMARY KEY,
    name VARCHAR(100),
    address VARCHAR(200),
    phone VARCHAR(15),
    email VARCHAR(100),
    user_type VARCHAR(20) -- residential/commercial
);
INSERT INTO User VALUES
(1,'Ramesh Kumar','Delhi','9876543210','ramesh@gmail.com','residential'),
(2,'Sita Sharma','Mumbai','9876543211','sita@gmail.com','residential'),
(3,'Amit Verma','Pune','9876543212','amit@gmail.com','commercial'),
(4,'Neha Singh','Bangalore','9876543213','neha@gmail.com','residential'),
(5,'Rahul Mehta','Ahmedabad','9876543214','rahul@gmail.com','commercial'),
(6,'Anjali Rao','Hyderabad','9876543215','anjali@gmail.com','residential'),
(7,'Vikas Jain','Jaipur','9876543216','vikas@gmail.com','residential'),
(8,'Pooja Iyer','Chennai','9876543217','pooja@gmail.com','commercial'),
(9,'Suresh Patel','Surat','9876543218','suresh@gmail.com','residential'),
(10,'Kiran Nair','Kochi','9876543219','kiran@gmail.com','commercial'),

(11,'Arjun Malhotra','Chandigarh','9876543220','arjun@gmail.com','residential'),
(12,'Meena Joshi','Indore','9876543221','meena@gmail.com','commercial'),
(13,'Rohit Agarwal','Noida','9876543222','rohit@gmail.com','residential'),
(14,'Sneha Kulkarni','Nagpur','9876543223','sneha@gmail.com','residential'),
(15,'Deepak Yadav','Gurgaon','9876543224','deepak@gmail.com','commercial'),
(16,'Kavita Deshmukh','Nashik','9876543225','kavita@gmail.com','residential'),
(17,'Sanjay Mishra','Prayagraj','9876543226','sanjay@gmail.com','commercial'),
(18,'Nidhi Bansal','Faridabad','9876543227','nidhi@gmail.com','residential'),
(19,'Manoj Tiwari','Gorakhpur','9876543228','manoj@gmail.com','residential'),
(20,'Ayesha Khan','Bhopal','9876543229','ayesha@gmail.com','commercial'),

(21,'Harsh Vardhan','Kanpur','9876543230','harsh@gmail.com','residential'),
(22,'Priya Chatterjee','Kolkata','9876543231','priya@gmail.com','commercial'),
(23,'Alok Srivastava','Lucknow','9876543232','alok@gmail.com','residential'),
(24,'Tanvi Patil','Kolhapur','9876543233','tanvi@gmail.com','residential'),
(25,'Imran Sheikh','Aurangabad','9876543234','imran@gmail.com','commercial'),
(26,'Sunita Verma','Bilaspur','9876543235','sunita@gmail.com','residential'),
(27,'Rajat Khanna','Amritsar','9876543236','rajat@gmail.com','commercial'),
(28,'Neeraj Gupta','Meerut','9876543237','neeraj@gmail.com','residential'),
(29,'Shalini Saxena','Bareilly','9876543238','shalini@gmail.com','residential'),
(30,'Faizan Ali','Aligarh','9876543239','faizan@gmail.com','commercial'),

(31,'Pankaj Soni','Udaipur','9876543240','pankaj@gmail.com','residential'),
(32,'Ritu Arora','Panipat','9876543241','ritu@gmail.com','commercial'),
(33,'Mohit Bhatia','Rohtak','9876543242','mohit@gmail.com','residential'),
(34,'Aarti Kapoor','Ambala','9876543243','aarti@gmail.com','residential'),
(35,'Shubham Pandey','Rewa','9876543244','shubham@gmail.com','commercial'),
(36,'Preeti Nair','Thrissur','9876543245','preeti@gmail.com','residential'),
(37,'Gaurav Chauhan','Haridwar','9876543246','gaurav@gmail.com','commercial'),
(38,'Swati Kulkarni','Satara','9876543247','swati@gmail.com','residential'),
(39,'Naveen Reddy','Warangal','9876543248','naveen@gmail.com','commercial'),
(40,'Bhavana Shetty','Udupi','9876543249','bhavana@gmail.com','residential'),

(41,'Ashok Lal','Patna','9876543250','ashok@gmail.com','commercial'),
(42,'Komal Jain','Ratlam','9876543251','komal@gmail.com','residential'),
(43,'Yogesh Pawar','Solapur','9876543252','yogesh@gmail.com','residential'),
(44,'Irfan Pathan','Nanded','9876543253','irfan@gmail.com','commercial'),
(45,'Sonal Mehra','Shimla','9876543254','sonal@gmail.com','residential'),
(46,'Varun Saxena','Moradabad','9876543255','varun@gmail.com','commercial'),
(47,'Divya Iyer','Madurai','9876543256','divya@gmail.com','residential'),
(48,'Rakesh Thakur','Una','9876543257','rakesh@gmail.com','residential'),
(49,'Nitin Goyal','Hisar','9876543258','nitin@gmail.com','commercial'),
(50,'Ankita Bose','Durgapur','9876543259','ankita@gmail.com','residential'),

(51,'Saurabh Jain','Kota','9876543260','saurabh@gmail.com','commercial'),
(52,'Payal Gupta','Mathura','9876543261','payal@gmail.com','residential'),
(53,'Ravi Shankar','Ballia','9876543262','ravi@gmail.com','residential'),
(54,'Pallavi Kulkarni','Latur','9876543263','pallavi@gmail.com','commercial'),
(55,'Zeeshan Ahmed','Rampur','9876543264','zeeshan@gmail.com','residential'),
(56,'Manisha Roy','Siliguri','9876543265','manisha@gmail.com','commercial'),
(57,'Akash Tomar','Bulandshahr','9876543266','akash@gmail.com','residential'),
(58,'Rekha Pillai','Kollam','9876543267','rekha@gmail.com','residential'),
(59,'Sameer Qureshi','Muzaffarnagar','9876543268','sameer@gmail.com','commercial'),
(60,'Anupama Das','Cuttack','9876543269','anupama@gmail.com','residential');
use projectdb;
select * from User;
use projectdb;
CREATE TABLE Waste_Type (
    waste_type_id INT PRIMARY KEY,
    type_name VARCHAR(50),
    description VARCHAR(200)
);
INSERT INTO Waste_Type VALUES
(1,'Wet Waste','Food and biodegradable waste'),
(2,'Dry Waste','Plastic, paper, metal'),
(3,'Hazardous Waste','Chemical and medical waste'),
(4,'E-Waste','Electronic waste'),
(5,'Construction Waste','Debris and rubble'),
(6,'Garden Waste','Leaves and branches');

CREATE TABLE Waste_Bin (
    bin_id INT PRIMARY KEY,
    location VARCHAR(200),
    capacity_kg INT,
    waste_type_id INT,
    FOREIGN KEY (waste_type_id) REFERENCES Waste_Type(waste_type_id)
);
INSERT INTO Waste_Bin VALUES
(1,'Sector 1',100,1),
(2,'Sector 2',120,2),
(3,'Sector 3',150,3),
(4,'Sector 4',100,4),
(5,'Sector 5',130,5),
(6,'Sector 6',140,6),
(7,'Sector 7',110,1),
(8,'Sector 8',160,2),
(9,'Sector 9',120,3),
(10,'Sector 10',150,4),
(11,'Sector 11',130,5),
(12,'Sector 12',170,6),
(13,'Sector 13',140,1),
(14,'Sector 14',110,2),
(15,'Sector 15',160,3),
(16,'Sector 16',120,4),
(17,'Sector 17',150,5),
(18,'Sector 18',130,6),
(19,'Sector 19',170,1),
(20,'Sector 20',140,2),
(21,'Sector 21',160,3),
(22,'Sector 22',120,4),
(23,'Sector 23',150,5),
(24,'Sector 24',130,6),
(25,'Sector 25',170,1),
(26,'Sector 26',140,2),
(27,'Sector 27',160,3),
(28,'Sector 28',120,4),
(29,'Sector 29',150,5),
(30,'Sector 30',130,6),

(31,'Sector 31',170,1),
(32,'Sector 32',140,2),
(33,'Sector 33',160,3),
(34,'Sector 34',120,4),
(35,'Sector 35',150,5),
(36,'Sector 36',130,6),
(37,'Sector 37',170,1),
(38,'Sector 38',140,2),
(39,'Sector 39',160,3),
(40,'Sector 40',120,4),

(41,'Sector 41',150,5),
(42,'Sector 42',130,6),
(43,'Sector 43',170,1),
(44,'Sector 44',140,2),
(45,'Sector 45',160,3),
(46,'Sector 46',120,4),
(47,'Sector 47',150,5),
(48,'Sector 48',130,6),
(49,'Sector 49',170,1),
(50,'Sector 50',140,2);

CREATE TABLE Vehicle (
    vehicle_id INT PRIMARY KEY,
    vehicle_number VARCHAR(20),
    capacity_kg INT,
    driver_name VARCHAR(100)
);
INSERT INTO Vehicle VALUES
(1,'DL01AB1234',500,'Driver1'),
(2,'MH02CD5678',600,'Driver2'),
(3,'KA03EF9012',700,'Driver3'),
(4,'TN04GH3456',550,'Driver4'),
(5,'GJ05IJ7890',650,'Driver5');

INSERT INTO Vehicle VALUES
(6,'RJ06KL1122',580,'Driver6'),
(7,'UP07MN3344',620,'Driver7'),
(8,'HR08OP5566',700,'Driver8'),
(9,'PB09QR7788',540,'Driver9'),
(10,'WB10ST9900',660,'Driver10'),

(11,'MP11UV1234',720,'Driver11'),
(12,'CG12WX5678',600,'Driver12'),
(13,'OD13YZ9012',680,'Driver13'),
(14,'BR14AB3456',560,'Driver14'),
(15,'JK15CD7890',640,'Driver15'),

(16,'AS16EF1122',710,'Driver16'),
(17,'TR17GH3344',590,'Driver17'),
(18,'ML18IJ5566',650,'Driver18'),
(19,'MN19KL7788',700,'Driver19'),
(20,'AR20MN9900',620,'Driver20');

CREATE TABLE Worker (
    worker_id INT PRIMARY KEY,
    name VARCHAR(100),
    role VARCHAR(50),
    phone VARCHAR(15)
);
INSERT INTO Worker VALUES
(1,'Worker1','Collector','8000000001'),
(2,'Worker2','Driver','8000000002'),
(3,'Worker3','Supervisor','8000000003'),
(4,'Worker4','Collector','8000000004'),
(5,'Worker5','Collector','8000000005');
INSERT INTO Worker VALUES
(6,'Worker6','Driver','8000000006'),
(7,'Worker7','Collector','8000000007'),
(8,'Worker8','Supervisor','8000000008'),
(9,'Worker9','Collector','8000000009'),
(10,'Worker10','Driver','8000000010'),

(11,'Worker11','Collector','8000000011'),
(12,'Worker12','Supervisor','8000000012'),
(13,'Worker13','Collector','8000000013'),
(14,'Worker14','Driver','8000000014'),
(15,'Worker15','Collector','8000000015');

CREATE TABLE Collection_Schedule (
    schedule_id INT PRIMARY KEY,
    bin_id INT,
    vehicle_id INT,
    collection_date DATE,
    FOREIGN KEY (bin_id) REFERENCES Waste_Bin(bin_id),
    FOREIGN KEY (vehicle_id) REFERENCES Vehicle(vehicle_id)
);

INSERT INTO Collection_Schedule VALUES
(1,1,1,'2025-01-01'),
(2,2,2,'2025-01-02'),
(3,3,3,'2025-01-03'),
(4,4,4,'2025-01-04'),
(5,5,5,'2025-01-05'),

(6,6,6,'2025-01-06'),
(7,7,7,'2025-01-07'),
(8,8,8,'2025-01-08'),
(9,9,9,'2025-01-09'),
(10,10,10,'2025-01-10'),

(11,11,11,'2025-01-11'),
(12,12,12,'2025-01-12'),
(13,13,13,'2025-01-13'),
(14,14,14,'2025-01-14'),
(15,15,15,'2025-01-15'),

(16,16,16,'2025-01-16'),
(17,17,17,'2025-01-17'),
(18,18,18,'2025-01-18'),
(19,19,19,'2025-01-19'),
(20,20,20,'2025-01-20');


CREATE TABLE Waste_Collection (
    collection_id INT PRIMARY KEY,
    schedule_id INT,
    collected_weight_kg INT,
    collection_status VARCHAR(20),
    FOREIGN KEY (schedule_id) REFERENCES Collection_Schedule(schedule_id)
);
INSERT INTO Waste_Collection VALUES
(1,1,80,'Completed'),
(2,2,90,'Completed'),
(3,3,70,'Completed'),
(4,4,60,'Completed'),
(5,5,100,'Completed');  

INSERT INTO Waste_Collection VALUES
(6,6,85,'Completed'),
(7,7,95,'Not Completed'),
(8,8,75,'Completed'),
(9,9,65,'Not Completed'),
(10,10,110,'Completed'),

(11,11,90,'Completed'),
(12,12,100,'Not Completed'),
(13,13,80,'Completed'),
(14,14,70,'Not Completed'),
(15,15,120,'Completed'),

(16,16,95,'Completed'),
(17,17,105,'Not Completed'),
(18,18,85,'Completed'),
(19,19,75,'Not Completed'),
(20,20,130,'Completed'),

(21,1,88,'Completed'),
(22,2,92,'Not Completed'),
(23,3,78,'Completed'),
(24,4,68,'Not Completed'),
(25,5,115,'Completed'),

(26,6,90,'Completed'),
(27,7,98,'Not Completed'),
(28,8,82,'Completed'),
(29,9,72,'Not Completed'),
(30,10,125,'Completed'),

(31,11,97,'Completed'),
(32,12,108,'Not Completed'),
(33,13,86,'Completed'),
(34,14,76,'Not Completed'),
(35,15,135,'Completed');

-- Overall Waste Collection Performance
use projectdb;
SELECT collection_status, COUNT(*) AS total_collections
FROM Waste_Collection
GROUP BY collection_status;

