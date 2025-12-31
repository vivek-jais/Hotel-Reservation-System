-- MORE COMPLEX QUERY
/* 1. Total revenue per hotel  */
SELECT 
    h.id AS hotelId,
    h.name AS hotelName,
    SUM(r.totalPrice) AS totalRevenue
FROM Reservation r
JOIN Hotel h ON r.hotelId = h.id
WHERE r.isPaid = TRUE
GROUP BY h.id, h.name
ORDER BY totalRevenue DESC;


/* 2️⃣ Rooms that have NEVER been reserved  */
SELECT *
FROM Room
WHERE (roomNo, hotelId) NOT IN (
    SELECT roomNo, hotelId
    FROM Reservation
);

/* 3. Hotels where average room price is above global average price */
SELECT h.id, h.name
FROM Hotel h
JOIN Room r ON h.id = r.hotelId
GROUP BY h.id, h.name
HAVING AVG(r.pricePerNight) >
       (SELECT AVG(pricePerNight) FROM Room);

/* 4. Count total reservations per user (Subquery inside SELECT) */
SELECT 
    u.id AS userId,
    u.username,
    (SELECT COUNT(*) 
     FROM Reservation r 
     WHERE r.userId = u.id) AS reservationCount
FROM User u;

/* 5. Most expensive reservation per user (Correlated Subquery) */
SELECT r.*
FROM Reservation r
WHERE r.totalPrice = (
    SELECT MAX(r2.totalPrice)
    FROM Reservation r2
    WHERE r2.userId = r.userId
);


/* 6. Hotels that have more than 5 pending reservations */
SELECT 
    h.id AS hotelId,
    h.name,
    COUNT(*) AS pendingReservations
FROM Reservation r
JOIN Hotel h ON r.hotelId = h.id
WHERE r.status = 'PENDING'
GROUP BY h.id, h.name
HAVING COUNT(*) > 5;

/* 7. Last reservation made for each room (Nested MAX subquery) */
SELECT r.*
FROM Reservation r
WHERE r.checkInDate = (
    SELECT MAX(r2.checkInDate)
    FROM Reservation r2
    WHERE r2.roomNo = r.roomNo
      AND r2.hotelId = r.hotelId
);

/* 8. Users who spent more than the average total spending */
SELECT 
    u.id AS userId,
    u.username,
    SUM(r.totalPrice) AS totalSpent
FROM User u
JOIN Reservation r ON u.id = r.userId
GROUP BY u.id, u.username
HAVING SUM(r.totalPrice) > (
    SELECT AVG(totalSpent)
    FROM (
        SELECT SUM(totalPrice) AS totalSpent
        FROM Reservation
        GROUP BY userId
    ) AS x
);

/* 9. Most booked room type for each hotel (Window function) */
SELECT h.name AS hotelName, t.roomType
FROM (
    SELECT 
        r.hotelId,
        rm.roomType,
        COUNT(*) AS bookings,
        RANK() OVER (PARTITION BY r.hotelId ORDER BY COUNT(*) DESC) AS rk
    FROM Reservation r
    JOIN Room rm 
        ON rm.roomNo = r.roomNo 
       AND rm.hotelId = r.hotelId
    GROUP BY r.hotelId, rm.roomType
) AS t
JOIN Hotel h ON t.hotelId = h.id
WHERE t.rk = 1;

/* 10. Monthly revenue for each hotel (Corrected JOIN + DATE grouping) */
SELECT 
    h.name AS hotelName,
    DATE_FORMAT(r.checkInDate, '%Y-%m') AS yearMonth,
    SUM(r.totalPrice) AS monthlyRevenue
FROM Reservation r
JOIN Hotel h ON r.hotelId = h.id
GROUP BY h.name, yearMonth
ORDER BY yearMonth DESC, monthlyRevenue DESC;

