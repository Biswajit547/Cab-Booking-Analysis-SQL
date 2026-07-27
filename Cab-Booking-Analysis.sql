CREATE DATABASE Cab_Booking_System;
USE Cab_Booking_System;

CREATE TABLE Customers (
	Customer_Id INT PRIMARY KEY,
    Customer_Name VARCHAR(50),
    Phone VARCHAR(10),
    Email VARCHAR(100),
    Registration_Date DATE 
);

INSERT INTO Customers VALUES
(1,'Rahul Sharma','9876543210','rahul@gmail.com','2025-01-05'),
(2,'Priya Singh','9876543211','priya@gmail.com','2025-01-10'),
(3,'Amit Kumar','9876543212','amit@gmail.com','2025-01-15'),
(4,'Sneha Das','9876543213','sneha@gmail.com','2025-01-20'),
(5,'Rohan Gupta','9876543214','rohan@gmail.com','2025-01-25'),
(6,'Neha Patel','9876543215','neha@gmail.com','2025-02-01'),
(7,'Vikas Roy','9876543216','vikas@gmail.com','2025-02-05'),
(8,'Anjali Verma','9876543217','anjali@gmail.com','2025-02-10'),
(9,'Karan Mehta','9876543218','karan@gmail.com','2025-02-15'),
(10,'Pooja Nair','9876543219','pooja@gmail.com','2025-02-20'),
(11,'Arjun Rao','9876543220','arjun@gmail.com','2025-02-25'),
(12,'Meera Joshi','9876543221','meera@gmail.com','2025-03-01'),
(13,'Deepak Yadav','9876543222','deepak@gmail.com','2025-03-05'),
(14,'Kavya Reddy','9876543223','kavya@gmail.com','2025-03-10'),
(15,'Nitin Jain','9876543224','nitin@gmail.com','2025-03-15'),
(16,'Shreya Sen','9876543225','shreya@gmail.com','2025-03-20'),
(17,'Manish Paul','9876543226','manish@gmail.com','2025-03-25'),
(18,'Divya Kapoor','9876543227','divya@gmail.com','2025-04-01'),
(19,'Suresh Iyer','9876543228','suresh@gmail.com','2025-04-05'),
(20,'Ritika Shah','9876543229','ritika@gmail.com','2025-04-10');

SELECT * FROM Customers;

CREATE TABLE Drivers (
	Driver_Id INT PRIMARY KEY,
    Driver_Name VARCHAR(100),
    Phone VARCHAR (10),
    Joining_Date DATE 
);

INSERT INTO Drivers VALUES
(1,'Rajesh Kumar','9000000001','2024-01-01'),
(2,'Sanjay Singh','9000000002','2024-01-05'),
(3,'Ravi Sharma','9000000003','2024-01-10'),
(4,'Ajay Das','9000000004','2024-01-15'),
(5,'Sunil Gupta','9000000005','2024-01-20'),
(6,'Anil Roy','9000000006','2024-01-25'),
(7,'Mahesh Patel','9000000007','2024-02-01'),
(8,'Dinesh Verma','9000000008','2024-02-05'),
(9,'Kiran Rao','9000000009','2024-02-10'),
(10,'Prakash Jain','9000000010','2024-02-15'),
(11,'Harish Sen','9000000011','2024-02-20'),
(12,'Vijay Nair','9000000012','2024-02-25'),
(13,'Ramesh Iyer','9000000013','2024-03-01'),
(14,'Ganesh Paul','9000000014','2024-03-05'),
(15,'Lokesh Reddy','9000000015','2024-03-10'),
(16,'Arvind Kumar','9000000016','2024-03-15'),
(17,'Krishna Das','9000000017','2024-03-20'),
(18,'Sathish Roy','9000000018','2024-03-25'),
(19,'Mohan Singh','9000000019','2024-04-01'),
(20,'Rohit Sharma','9000000020','2024-04-05');

SELECT * FROM Drivers;

CREATE TABLE  Cabs (
	Cab_Id INT PRIMARY KEY,
    Driver_Id INT,
    Cab_Type VARCHAR(20),
    Vehicle_Number VARCHAR(20),
    FOREIGN KEY (Driver_Id)
    REFERENCES DriverS(Driver_Id)
);

INSERT INTO Cabs VALUES
(1,1,'Sedan','KA01AB1001'),
(2,2,'SUV','KA01AB1002'),
(3,3,'Sedan','KA01AB1003'),
(4,4,'Mini','KA01AB1004'),
(5,5,'SUV','KA01AB1005'),
(6,6,'Sedan','KA01AB1006'),
(7,7,'Mini','KA01AB1007'),
(8,8,'SUV','KA01AB1008'),
(9,9,'Sedan','KA01AB1009'),
(10,10,'Mini','KA01AB1010'),
(11,11,'SUV','KA01AB1011'),
(12,12,'Sedan','KA01AB1012'),
(13,13,'Mini','KA01AB1013'),
(14,14,'SUV','KA01AB1014'),
(15,15,'Sedan','KA01AB1015'),
(16,16,'Mini','KA01AB1016'),
(17,17,'SUV','KA01AB1017'),
(18,18,'Sedan','KA01AB1018'),
(19,19,'Mini','KA01AB1019'),
(20,20,'SUV','KA01AB1020');

SELECT * FROM Cabs;

CREATE TABLE Bookings (
	Booking_Id INT PRIMARY KEY,
    Customer_Id INT,
    Cab_Id INT,
    Booking_Time DATETIME,
    Pickup_Location VARCHAR(100),
    Dropoff_Location VARCHAR(100),
    Status VARCHAR(20),
    FOREIGN KEY (Customer_Id)
    REFERENCES Customers(Customer_Id),
    FOREIGN KEY (Cab_Id)
    REFERENCES Cabs(Cab_Id)
);

INSERT INTO Bookings VALUES
(1,1,1,'2025-05-01 08:00:00','Whitefield','Airport','Completed'),
(2,2,2,'2025-05-02 09:00:00','Marathahalli','MG Road','Completed'),
(3,3,3,'2025-05-03 10:00:00','Airport','Whitefield','Cancelled'),
(4,4,4,'2025-05-04 11:00:00','BTM','Electronic City','Completed'),
(5,5,5,'2025-05-05 12:00:00','HSR','Koramangala','Completed'),
(6,6,6,'2025-05-06 08:30:00','Whitefield','Airport','Completed'),
(7,7,7,'2025-05-07 09:15:00','BTM','MG Road','Cancelled'),
(8,8,8,'2025-05-08 10:45:00','HSR','Airport','Completed'),
(9,9,9,'2025-05-09 11:20:00','Marathahalli','Whitefield','Completed'),
(10,10,10,'2025-05-10 12:30:00','Airport','BTM','Completed'),
(11,11,11,'2025-05-11 08:00:00','Whitefield','Koramangala','Completed'),
(12,12,12,'2025-05-12 09:00:00','HSR','MG Road','Cancelled'),
(13,13,13,'2025-05-13 10:00:00','BTM','Airport','Completed'),
(14,14,14,'2025-05-14 11:00:00','Marathahalli','Electronic City','Completed'),
(15,15,15,'2025-05-15 12:00:00','Airport','HSR','Completed'),
(16,16,16,'2025-05-16 08:00:00','Whitefield','MG Road','Completed'),
(17,17,17,'2025-05-17 09:00:00','BTM','Whitefield','Cancelled'),
(18,18,18,'2025-05-18 10:00:00','HSR','Airport','Completed'),
(19,19,19,'2025-05-19 11:00:00','Marathahalli','BTM','Completed'),
(20,20,20,'2025-05-20 12:00:00','Airport','MG Road','Completed');

INSERT INTO Bookings VALUES
(21,1,1,'2025-05-21 09:00:00','Whitefield','Airport','Completed'),
(22,1,1,'2025-05-22 10:00:00','Airport','MG Road','Completed'),
(23,2,2,'2025-05-23 11:00:00','BTM','HSR','Completed'),
(24,2,2,'2025-05-24 12:00:00','HSR','Airport','Completed'),
(25,2,2,'2025-05-25 01:00:00','Airport','Whitefield','Completed'),
(26,5,5,'2025-05-26 02:00:00','MG Road','BTM','Completed'),
(27,5,5,'2025-05-27 03:00:00','BTM','Airport','Completed'),
(28,5,5,'2025-05-28 04:00:00','Airport','HSR','Completed');

INSERT INTO Bookings VALUES
(29,1,1,'2025-05-02 14:00:00','Whitefield','Airport','Completed'),
(30,2,2,'2025-05-02 15:00:00','BTM','MG Road','Completed'),
(31,3,3,'2025-05-02 16:00:00','HSR','Airport','Completed'),
(32,4,4,'2025-05-02 17:00:00','Airport','BTM','Completed'),
(33,5,5,'2025-05-02 18:00:00','Whitefield','HSR','Completed');

SELECT * FROM Bookings;

CREATE TABLE TripDetails (
	Trip_Id INT PRIMARY KEY,
    Booking_Id INT,
    Start_Time DATETIME,
    End_Time DATETIME,
    Distance_KM DECIMAL(10,2),
    Fare DECIMAL(10,2),
    FOREIGN KEY (Booking_Id)
    REFERENCES Bookings(Booking_Id)
);

INSERT INTO TripDetails VALUES
(1,1,'2025-05-01 08:10:00','2025-05-01 09:00:00',35,750),
(2,2,'2025-05-02 09:05:00','2025-05-02 09:45:00',12,300),
(3,4,'2025-05-04 11:05:00','2025-05-04 11:40:00',10,250),
(4,5,'2025-05-05 12:05:00','2025-05-05 12:35:00',8,220),
(5,6,'2025-05-06 08:35:00','2025-05-06 09:20:00',34,720),
(6,8,'2025-05-08 10:50:00','2025-05-08 11:40:00',30,650),
(7,9,'2025-05-09 11:25:00','2025-05-09 12:05:00',15,350),
(8,10,'2025-05-10 12:35:00','2025-05-10 01:20:00',18,420),
(9,11,'2025-05-11 08:05:00','2025-05-11 08:55:00',20,500),
(10,13,'2025-05-13 10:05:00','2025-05-13 10:55:00',28,620),
(11,14,'2025-05-14 11:05:00','2025-05-14 11:50:00',22,520),
(12,15,'2025-05-15 12:05:00','2025-05-15 12:45:00',16,380),
(13,16,'2025-05-16 08:05:00','2025-05-16 08:45:00',14,340),
(14,18,'2025-05-18 10:05:00','2025-05-18 10:55:00',29,640),
(15,19,'2025-05-19 11:05:00','2025-05-19 11:50:00',17,400),
(16,20,'2025-05-20 12:05:00','2025-05-20 12:50:00',21,510);

UPDATE TripDetails SET Start_Time='2025-01-05 08:10:00' WHERE Trip_Id=1;
UPDATE TripDetails SET Start_Time='2025-01-15 09:05:00' WHERE Trip_Id=2;
UPDATE TripDetails SET Start_Time='2025-02-08 11:05:00' WHERE Trip_Id=3;
UPDATE TripDetails SET Start_Time='2025-02-20 12:05:00' WHERE Trip_Id=4;
UPDATE TripDetails SET Start_Time='2025-03-10 08:35:00' WHERE Trip_Id=5;
UPDATE TripDetails SET Start_Time='2025-03-25 10:50:00' WHERE Trip_Id=6;
UPDATE TripDetails SET Start_Time='2025-04-05 11:25:00' WHERE Trip_Id=7;
UPDATE TripDetails SET Start_Time='2025-04-18 12:35:00' WHERE Trip_Id=8;
UPDATE TripDetails SET Start_Time='2025-05-07 08:05:00' WHERE Trip_Id=9;
UPDATE TripDetails SET Start_Time='2025-05-22 10:05:00' WHERE Trip_Id=10;
UPDATE TripDetails SET Start_Time='2025-06-02 11:05:00' WHERE Trip_Id=11;
UPDATE TripDetails SET Start_Time='2025-06-19 12:05:00' WHERE Trip_Id=12;
UPDATE TripDetails SET Start_Time='2025-07-04 08:05:00' WHERE Trip_Id=13;
UPDATE TripDetails SET Start_Time='2025-07-21 10:05:00' WHERE Trip_Id=14;
UPDATE TripDetails SET Start_Time='2025-08-09 11:05:00' WHERE Trip_Id=15;
UPDATE TripDetails SET Start_Time='2025-08-28 12:05:00' WHERE Trip_Id=16;
SELECT * FROM TripDetails;

CREATE TABLE Feedback (
	Feedback_Id INT PRIMARY KEY,
    Booking_Id INT, 
    Rating DECIMAL(2,1),
    Comments VARCHAR(255),
    FOREIGN KEY (Booking_Id)
    REFERENCES Bookings(Booking_Id)
);

INSERT INTO Feedback
(Feedback_Id, Booking_Id, Rating, Comments, Cancellation_Reason)
VALUES
(1,1,4.5,'Good Ride',NULL),
(2,2,4.0,'Comfortable Journey',NULL),

(3,3,0.0,'Booking Cancelled','Driver Late'),

(4,4,3.5,'Average Service',NULL),
(5,5,5.0,'Excellent Ride',NULL),
(6,6,4.2,'Good Driver',NULL),

(7,7,0.0,'Booking Cancelled','High Fare'),

(8,8,4.8,'Very Nice Experience',NULL),
(9,9,3.9,'Satisfied',NULL),
(10,10,4.4,'Good Driver',NULL),

(11,11,2.8,'Late Pickup',NULL),

(12,12,0.0,'Booking Cancelled','No Cab Available'),

(13,13,4.6,'Smooth Ride',NULL),
(14,14,3.2,'Okay Service',NULL),
(15,15,4.7,'Excellent Ride',NULL),

(16,16,2.9,'Driver Behaviour Issue',NULL),

(17,17,0.0,'Booking Cancelled','Changed Plans'),

(18,18,4.3,'Good Service',NULL),
(19,19,3.8,'Nice Experience',NULL),
(20,20,4.9,'Outstanding Ride',NULL);

SELECT * FROM Feedback;

-- Customer and Booking Analysis 
-- 1. Identify customers who have completed the most bookings. What insights can you draw about their behavior? 
SELECT C.Customer_Id,
	   C.Customer_Name,
       COUNT(*) AS Total_Bookings
FROM Customers C JOIN Bookings B
ON C.Customer_Id = B.Customer_Id
WHERE  B.Status = 'Completed'
GROUP BY C.Customer_Id, C.Customer_Name
ORDER BY Total_Bookings DESC;

-- 2. Find customers who have canceled more than 30% of their total bookings. What could be the reason for frequent cancellations? 
SELECT C.Customer_Id,
	   C.Customer_Name,
	   (SUM(B.Status  = 'Cancelled') / COUNT(*)) * 100 AS Cancel_Percent
FROM Customers C JOIN Bookings B
ON C.Customer_Id = B.Customer_Id
GROUP BY C.Customer_Id, C.Customer_Name
HAVING Cancel_Percent > 30;

-- 3. Determine the busiest day of the week for bookings. How can the company optimize cab availability on peak days? 
SELECT DAYNAME (Booking_Time) AS Day_Name,
	   COUNT(*) AS Total_Bookings
FROM Bookings 
GROUP BY DAYNAME (Booking_Time)
ORDER BY Total_Bookings DESC;

-- Driver Performance & Efficiency 
-- 1. Identify drivers who have received an average rating below 3.0 in the past three months. What strategies can be implemented to improve their performance? 
SELECT
    d.Driver_Id,
    d.Driver_Name,
    AVG(f.Rating) AS Avg_Rating
FROM Drivers d
JOIN Cabs c
ON d.Driver_Id = c.Driver_Id
JOIN Bookings b
ON c.Cab_Id = b.Cab_Id
JOIN Feedback f
ON b.Booking_Id = f.Booking_Id
GROUP BY d.Driver_Id, d.Driver_Name
HAVING AVG(f.Rating) < 3;

-- 2. Find the top 5 drivers who have completed the longest trips in terms of distance. What does this say about their working patterns? 
SELECT 
	D.Driver_Name,
    SUM(T.Distance_KM) AS Total_Distance 
FROM Drivers D JOIN Cabs C 
ON D.Driver_Id = C.Driver_Id
JOIN Bookings B 
ON C.Cab_Id = B.Cab_Id
JOIN TripDetails T
ON B.Booking_Id = T.Booking_Id 
GROUP BY D.Driver_Name
ORDER BY Total_Distance DESC
LIMIT 5;

-- 3. Identify drivers with a high percentage of canceled trips. Could this indicate driver unreliability? 
SELECT 
	D.Driver_Name,
    COUNT(CASE WHEN B.Status = 'Cancelled' THEN 1 END) * 100
    /COUNT(*) AS Cancel_Percent
FROM Drivers D JOIN Cabs C 
ON D.Driver_Id = C.Driver_Id
JOIN Bookings B 
ON C.Cab_Id = B.Cab_Id
GROUP BY D.Driver_Name 
ORDER BY Cancel_Percent DESC;

-- Revenue & Business Metrics 
-- 1. Calculate the total revenue generated by completed bookings in the last 6 months. How has the revenue trend changed over time? 
SELECT
    MONTHNAME(t.Start_Time) AS MonthName,
    SUM(t.Fare) AS Revenue
FROM TripDetails t
JOIN Bookings b
ON t.Booking_Id = b.Booking_Id
WHERE b.Status = 'Completed'
AND t.Start_Time >= DATE_SUB(
    (SELECT MAX(Start_Time) FROM TripDetails),
    INTERVAL 6 MONTH
)
GROUP BY MONTHNAME(t.Start_Time),
         MONTH(t.Start_Time)
ORDER BY MONTH(t.Start_Time);

-- 2. Identify the top 3 most frequently traveled routes based on PickupLocation and DropoffLocation. Should the company allocate more cabs to these routes? 
SELECT
    Pickup_Location,
    Dropoff_Location,
    COUNT(*) AS TotalTrips
FROM Bookings
GROUP BY Pickup_Location,Dropoff_Location
ORDER BY TotalTrips DESC
LIMIT 3;

-- 3. Determine if higher-rated drivers tend to complete more trips and earn higher fares. Is there a direct correlation between driver ratings and earnings? 
SELECT
    D.Driver_Name,
    AVG(F.Rating) AvgRating,
    COUNT(T.Trip_Id) TotalTrips,
    SUM(T.Fare) Earnings
FROM Drivers D
JOIN Cabs C
ON D.Driver_Id=C.Driver_Id
JOIN Bookings B
ON C.Cab_Id=B.Cab_Id
JOIN TripDetails T
ON B.Booking_Id=T.Booking_Id
JOIN Feedback F
ON B.Booking_Id=F.Booking_Id
GROUP BY D.Driver_Name;

-- Operational Efficiency & Optimization 
-- 1. Analyze the average waiting time (difference between booking time and trip start time) for different pickup locations. How can this be optimized to reduce delays? 
SELECT
    Pickup_Location,
    AVG (TIMESTAMPDIFF (MINUTE,Booking_Time,Start_Time) ) AS AvgWaitTime
FROM Bookings B
JOIN TripDetails T
ON B.Booking_Id=T.Booking_Id
GROUP BY Pickup_Location;

-- 2. Identify the most common reasons for trip cancellations from customer feedback. What actions can be taken to reduce cancellations? 
ALTER TABLE Feedback
ADD Cancellation_Reason VARCHAR(100);

SELECT
    Cancellation_Reason,
    COUNT(*) AS Total_Cancellations
FROM Feedback
WHERE Cancellation_Reason IS NOT NULL
GROUP BY Cancellation_Reason
ORDER BY Total_Cancellations DESC;

-- 3. Find out whether shorter trips (low-distance) contribute significantly to revenue. Should the company encourage more short-distance rides? 
SELECT
    CASE
        WHEN Distance_KM < 15 THEN 'Short Trip'
        ELSE 'Long Trip'
    END AS Trip_Type,
    COUNT(*) AS Total_Trips,
    SUM(Fare) AS Total_Revenue,
    ROUND(AVG(Fare),2) AS Avg_Fare
FROM TripDetails
GROUP BY Trip_Type;

-- Comparative & Predictive Analysis 
-- 1. Compare the revenue generated from 'Sedan' and 'SUV' cabs. Should the company invest more in a particular vehicle type? 
SELECT
    c.Cab_Type,
    COUNT(*) AS Total_Trips,
    SUM(t.Fare) AS Total_Revenue,
    ROUND(AVG(t.Fare),2) AS Avg_Fare
FROM Cabs c
JOIN Bookings b
ON c.Cab_Id = b.Cab_Id
JOIN TripDetails t
ON b.Booking_Id = t.Booking_Id
WHERE c.Cab_Type IN ('Sedan','SUV')
GROUP BY c.Cab_Type;

-- 2. Predict which customers are likely to stop using the service based on their last booking date and frequency of rides. How can customer retention be improved? 
SELECT
    c.Customer_Id,
    c.Customer_Name,
    MAX(b.Booking_Time) AS LastBookingDate,
    COUNT(*) AS TotalBookings
FROM Customers c
JOIN Bookings b
ON c.Customer_Id = b.Customer_Id
GROUP BY c.Customer_Id, c.Customer_Name
HAVING COUNT(*) < 2;

-- 3. Analyze whether weekend bookings differ significantly from weekday bookings. Should the company introduce dynamic pricing based on demand? 
SELECT
    CASE
        WHEN DAYNAME(b.Booking_Time) IN ('Saturday','Sunday')
        THEN 'Weekend'
        ELSE 'Weekday'
    END AS Booking_Type,
    COUNT(*) AS Total_Bookings,
    SUM(t.Fare) AS Total_Revenue,
    ROUND(AVG(t.Fare),2) AS Avg_Fare
FROM Bookings b
JOIN TripDetails t
ON b.Booking_Id = t.Booking_Id
WHERE b.Status = 'Completed'
GROUP BY Booking_Type;