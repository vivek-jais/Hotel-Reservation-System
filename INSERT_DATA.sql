use hotelease;

SET FOREIGN_KEY_CHECKS = 0;

TRUNCATE TABLE Room;
TRUNCATE TABLE Reservation;
TRUNCATE TABLE Payments;
TRUNCATE TABLE Hotel;

SET FOREIGN_KEY_CHECKS = 1;


INSERT INTO Hotel (name, address, contact, city, ownerId) VALUES
('The Taj Mahal Palace', 'Apollo Bandar, Colaba', '02266653366', 'Mumbai', 8),
('The Leela Palace', 'Diplomatic Enclave, Chanakyapuri', '01139331234', 'New Delhi', 8),
('ITC Gardenia', '1 Residency Road', '08022119898', 'Bengaluru', 8),
('The Park Hyatt', 'Velachery Main Road', '04471771234', 'Chennai', 8),
('Novotel Hyderabad Convention Centre', 'Hitech City', '04066824444', 'Hyderabad', 8),
('JW Marriott Pune', 'Senapati Bapat Road', '02066833333', 'Pune', 8),
('The Oberoi Grand', '15 Jawaharlal Nehru Road', '03322492323', 'Kolkata', 8),
('Rambagh Palace', 'Bhawani Singh Road', '01416672123', 'Jaipur', 8),
('Hyatt Regency', 'Ashram Road', '07940171234', 'Ahmedabad', 8),
('The Leela Goa', 'Mobor Beach, Cavelossim', '08322875200', 'Goa', 8);

INSERT INTO Room (roomNo, hotelId, roomType, pricePerNight, capacity, isAvailable) VALUES
-- Taj Mahal Palace (Hotel 1)
(101,1,'AC',8500,2,TRUE),(102,1,'AC',9000,2,TRUE),(103,1,'AC',12000,3,TRUE),
(104,1,'NON_AC',7000,2,TRUE),(105,1,'AC',15000,4,TRUE),(106,1,'AC',11000,3,TRUE),
(107,1,'NON_AC',6500,2,TRUE),(108,1,'AC',13000,3,TRUE),(109,1,'AC',14000,4,TRUE),(110,1,'NON_AC',7500,2,TRUE),

-- The Leela Palace Delhi (Hotel 2)
(101,2,'AC',10000,2,TRUE),(102,2,'AC',11000,2,TRUE),(103,2,'AC',15000,3,TRUE),
(104,2,'NON_AC',8000,2,TRUE),(105,2,'AC',17000,4,TRUE),(106,2,'AC',13000,3,TRUE),
(107,2,'NON_AC',7500,2,TRUE),(108,2,'AC',14000,3,TRUE),(109,2,'AC',16000,4,TRUE),(110,2,'NON_AC',8500,2,TRUE),

-- ITC Gardenia Bengaluru (Hotel 3)
(101,3,'AC',7000,2,TRUE),(102,3,'AC',7500,2,TRUE),(103,3,'AC',9000,3,TRUE),
(104,3,'NON_AC',5500,2,TRUE),(105,3,'AC',10000,3,TRUE),(106,3,'AC',8500,2,TRUE),
(107,3,'NON_AC',5200,2,TRUE),(108,3,'AC',9300,3,TRUE),(109,3,'AC',11000,4,TRUE),(110,3,'NON_AC',5800,2,TRUE),

-- Park Hyatt Chennai (Hotel 4)
(101,4,'AC',6500,2,TRUE),(102,4,'AC',7000,2,TRUE),(103,4,'AC',9000,3,TRUE),
(104,4,'NON_AC',5000,2,TRUE),(105,4,'AC',9500,3,TRUE),(106,4,'AC',8000,2,TRUE),
(107,4,'NON_AC',4800,2,TRUE),(108,4,'AC',8800,3,TRUE),(109,4,'AC',10500,4,TRUE),(110,4,'NON_AC',5200,2,TRUE),

-- Novotel Hyderabad (Hotel 5)
(101,5,'AC',5500,2,TRUE),(102,5,'AC',6000,2,TRUE),(103,5,'AC',7500,3,TRUE),
(104,5,'NON_AC',4000,2,TRUE),(105,5,'AC',8000,3,TRUE),(106,5,'AC',6800,2,TRUE),
(107,5,'NON_AC',3900,2,TRUE),(108,5,'AC',7200,3,TRUE),(109,5,'AC',9000,4,TRUE),(110,5,'NON_AC',4300,2,TRUE),

-- JW Marriott Pune (Hotel 6)
(101,6,'AC',8500,2,TRUE),(102,6,'AC',9000,2,TRUE),(103,6,'AC',11000,3,TRUE),
(104,6,'NON_AC',7000,2,TRUE),(105,6,'AC',13000,4,TRUE),(106,6,'AC',9500,2,TRUE),
(107,6,'NON_AC',6500,2,TRUE),(108,6,'AC',11500,3,TRUE),(109,6,'AC',14500,4,TRUE),(110,6,'NON_AC',7200,2,TRUE),

-- Oberoi Grand Kolkata (Hotel 7)
(101,7,'AC',6000,2,TRUE),(102,7,'AC',6500,2,TRUE),(103,7,'AC',9000,3,TRUE),
(104,7,'NON_AC',4500,2,TRUE),(105,7,'AC',10000,3,TRUE),(106,7,'AC',7500,2,TRUE),
(107,7,'NON_AC',4200,2,TRUE),(108,7,'AC',8500,3,TRUE),(109,7,'AC',10500,4,TRUE),(110,7,'NON_AC',4800,2,TRUE),

-- Rambagh Palace Jaipur (Hotel 8)
(101,8,'AC',9000,2,TRUE),(102,8,'AC',9500,2,TRUE),(103,8,'AC',14000,3,TRUE),
(104,8,'NON_AC',7500,2,TRUE),(105,8,'AC',16000,4,TRUE),(106,8,'AC',12000,3,TRUE),
(107,8,'NON_AC',7200,2,TRUE),(108,8,'AC',15000,3,TRUE),(109,8,'AC',17000,4,TRUE),(110,8,'NON_AC',8200,2,TRUE),

-- Hyatt Regency Ahmedabad (Hotel 9)
(101,9,'AC',5500,2,TRUE),(102,9,'AC',6000,2,TRUE),(103,9,'AC',8200,3,TRUE),
(104,9,'NON_AC',4200,2,TRUE),(105,9,'AC',9000,3,TRUE),(106,9,'AC',7000,2,TRUE),
(107,9,'NON_AC',4000,2,TRUE),(108,9,'AC',8300,3,TRUE),(109,9,'AC',9800,4,TRUE),(110,9,'NON_AC',4600,2,TRUE),

-- The Leela Goa (Hotel 10)
(101,10,'AC',7500,2,TRUE),(102,10,'AC',8000,2,TRUE),(103,10,'AC',11000,3,TRUE),
(104,10,'NON_AC',6000,2,TRUE),(105,10,'AC',13000,4,TRUE),(106,10,'AC',9500,2,TRUE),
(107,10,'NON_AC',5800,2,TRUE),(108,10,'AC',12000,3,TRUE),(109,10,'AC',15000,4,TRUE),(110,10,'NON_AC',6200,2,TRUE);

select * from hotel;
select * from room;

INSERT INTO Reservation 
(userId, roomNo, hotelId, checkInDate, checkOutDate, totalPrice, guests, status, paymentMethod, isPaid)
VALUES
(8,101,1,'2025-11-10 14:00:00','2025-11-12 10:00:00',17000,2,'COMPLETED','ONLINE',TRUE),

(8,104,3,'2025-11-20 14:00:00','2025-11-22 10:00:00',11000,2,'PENDING','CARD',FALSE),

(8,102,5,'2025-11-18 14:00:00','2025-11-19 10:00:00',6000,1,'CONFIRMED','ONLINE',TRUE),

(8,109,7,'2025-12-01 14:00:00','2025-12-03 10:00:00',21000,3,'PENDING','CASH',FALSE),

(8,110,2,'2025-11-05 14:00:00','2025-11-07 10:00:00',16000,2,'COMPLETED','CARD',TRUE),

(8,103,8,'2025-12-15 14:00:00','2025-12-18 10:00:00',42000,4,'CONFIRMED','ONLINE',TRUE),

(8,107,10,'2025-11-25 14:00:00','2025-11-26 10:00:00',5800,1,'PENDING','CASH',FALSE),

(8,101,4,'2025-11-02 14:00:00','2025-11-04 10:00:00',13500,2,'COMPLETED','ONLINE',TRUE),

(8,105,6,'2025-12-20 14:00:00','2025-12-23 10:00:00',39000,3,'CONFIRMED','CARD',TRUE),

(8,103,9,'2025-11-28 14:00:00','2025-11-30 10:00:00',16400,2,'PENDING','ONLINE',FALSE);

select * from reservation;


-- MORE COMPLEX QUERIES

/* 1️. Total revenue per hotel (JOIN + Aggregation) */
SELECT 
    h.hotelId,
    h.name AS hotelName,
    SUM(r.totalPrice) AS totalRevenue
FROM Reservation r
JOIN Hotel h ON r.hotelId = h.hotelId
WHERE r.isPaid = TRUE
GROUP BY h.hotelId, h.name
ORDER BY totalRevenue DESC;


/*2. Rooms that have NEVER been reserved (Nested NOT IN) */
SELECT *
FROM Room
WHERE (roomNo, hotelId) NOT IN (
    SELECT roomNo, hotelId
    FROM Reservation
);


/* 3️⃣ Hotels where average room price is above global average price */
SELECT h.hotelId, h.name
FROM Hotel h
JOIN Room r ON h.hotelId = r.hotelId
GROUP BY h.hotelId, h.name
HAVING AVG(r.pricePerNight) >
       (SELECT AVG(pricePerNight) FROM Room);


/*4. Count total reservations per user (Subquery inside SELECT) */
SELECT 
    u.userId,
    u.username,
    (SELECT COUNT(*) 
     FROM Reservation r 
     WHERE r.userId = u.userId) AS reservationCount
FROM User u;


/*5. Most expensive reservation per user (Correlated Subquery) */
SELECT r.*
FROM Reservation r
WHERE r.totalPrice = (
    SELECT MAX(r2.totalPrice)
    FROM Reservation r2
    WHERE r2.userId = r.userId
);


/*6. Hotels that have more than 5 pending reservations */
SELECT 
    h.hotelId,
    h.name,
    COUNT(*) AS pendingReservations
FROM Reservation r
JOIN Hotel h ON r.hotelId = h.hotelId
WHERE r.status = 'PENDING'
GROUP BY h.hotelId, h.name
HAVING COUNT(*) > 5;


/*7. Last reservation made for each room (Nested MAX subquery) */
SELECT r.*
FROM Reservation r
WHERE r.checkInDate = (
    SELECT MAX(r2.checkInDate)
    FROM Reservation r2
    WHERE r2.roomNo = r.roomNo
      AND r2.hotelId = r.hotelId
);


/*8. Users who spent more than the average total spending (Nested aggregates) */
SELECT 
    u.userId,
    u.username,
    SUM(r.totalPrice) AS totalSpent
FROM User u
JOIN Reservation r ON u.userId = r.userId
GROUP BY u.userId, u.username
HAVING SUM(r.totalPrice) > (
    SELECT AVG(totalSpent)
    FROM (
        SELECT SUM(totalPrice) AS totalSpent
        FROM Reservation
        GROUP BY userId
    ) AS x
);


/*9. Most booked room type for each hotel (Window function + JOIN) */
SELECT h.name AS hotelName, t.roomType
FROM (
    SELECT hotelId, roomType,
           COUNT(*) AS bookings,
           RANK() OVER (PARTITION BY hotelId ORDER BY COUNT(*) DESC) AS rk
    FROM Reservation res
    JOIN Room r ON res.roomNo = r.roomNo AND res.hotelId = r.hotelId
    GROUP BY hotelId, roomType
) AS t
JOIN Hotel h ON t.hotelId = h.hotelId
WHERE t.rk = 1;


/* 10. Monthly revenue for each hotel (GROUP BY + JOIN + Date aggregation) */
SELECT 
    h.name AS hotelName,
    DATE_FORMAT(r.checkInDate, '%Y-%m') AS yearMonth,
    SUM(r.totalPrice) AS monthlyRevenue
FROM Reservation r
JOIN Hotel h ON r.hotelId = h.hotelId
GROUP BY h.name, yearMonth
ORDER BY yearMonth DESC, monthlyRevenue DESC;







