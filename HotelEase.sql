-- Drop tables if they exist (for clean setup)
DROP TABLE IF EXISTS Payments;
DROP TABLE IF EXISTS Reservation;
DROP TABLE IF EXISTS Room;
DROP TABLE IF EXISTS Hotel;
DROP TABLE IF EXISTS User;

use hotelease;


CREATE TABLE User (
  id INT AUTO_INCREMENT PRIMARY KEY,
  username VARCHAR(255) NOT NULL,
  email VARCHAR(255) NOT NULL UNIQUE,
  password VARCHAR(255) NOT NULL,
  role ENUM('USER', 'OWNER', 'ADMIN') DEFAULT 'USER',
  recentSearchCities JSON,
  createdAt DATETIME DEFAULT CURRENT_TIMESTAMP,
  updatedAt DATETIME DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP
);

CREATE TABLE Hotel (
  id INT AUTO_INCREMENT PRIMARY KEY,
  name VARCHAR(255) NOT NULL,
  address VARCHAR(255) NOT NULL,
  contact VARCHAR(255) NOT NULL,
  city VARCHAR(255) NOT NULL,
  ownerId INT NOT NULL,
  createdAt DATETIME DEFAULT CURRENT_TIMESTAMP,
  updatedAt DATETIME DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  FOREIGN KEY (ownerId) REFERENCES User(id)
);

CREATE TABLE Room (
  roomNo INT NOT NULL,
  hotelId INT NOT NULL,
  roomType ENUM('AC', 'NON_AC') DEFAULT 'NON_AC',
  pricePerNight INT NOT NULL,
  capacity INT NOT NULL,
  isAvailable BOOLEAN DEFAULT FALSE,
  PRIMARY KEY (roomNo, hotelId),
  FOREIGN KEY (hotelId) REFERENCES Hotel(id)
);

CREATE TABLE Reservation (
  id INT AUTO_INCREMENT PRIMARY KEY,
  userId INT NOT NULL,
  roomNo INT NOT NULL,
  hotelId INT NOT NULL,
  checkInDate DATETIME NOT NULL,
  checkOutDate DATETIME NOT NULL,
  totalPrice FLOAT NOT NULL,
  guests INT NOT NULL,
  status ENUM('PENDING', 'CONFIRMED', 'CANCELLED', 'COMPLETED') DEFAULT 'PENDING',
  paymentMethod ENUM('CASH', 'CARD', 'ONLINE') DEFAULT 'ONLINE',
  isPaid BOOLEAN DEFAULT FALSE,
  createdAt DATETIME DEFAULT CURRENT_TIMESTAMP,
  updatedAt DATETIME DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  FOREIGN KEY (userId) REFERENCES User(id),
  FOREIGN KEY (hotelId) REFERENCES Hotel(id),
  FOREIGN KEY (roomNo, hotelId) REFERENCES Room(roomNo, hotelId)
);
drop table payments;

CREATE TABLE Payments (
  id INT AUTO_INCREMENT PRIMARY KEY,
  reservationId INT NOT NULL,
  userId INT NOT NULL,
  hotelId INT NOT NULL,
  amount FLOAT NOT NULL,
  paymentMethod ENUM('CASH', 'CARD', 'ONLINE') NOT NULL,
  paymentStatus ENUM('SUCCESS', 'FAILED', 'PENDING') DEFAULT 'PENDING',
  transactionId VARCHAR(255),
  createdAt DATETIME DEFAULT CURRENT_TIMESTAMP,

  -- Foreign Keys
  FOREIGN KEY (reservationId) REFERENCES Reservation(id)
    ON DELETE CASCADE,
  FOREIGN KEY (userId) REFERENCES User(id)
    ON DELETE CASCADE,
  FOREIGN KEY (hotelId) REFERENCES Hotel(id)
    ON DELETE CASCADE
);


-- Sample Data

-- Users
INSERT INTO User (username, email, password, role, recentSearchCities)
VALUES
  ('alice', 'alice@example.com', '$2a$10$hash1', 'USER', JSON_ARRAY('Delhi', 'Mumbai')),
  ('bob', 'bob@example.com', '$2a$10$hash2', 'OWNER', JSON_ARRAY('Chennai')),
  ('admin', 'admin@example.com', '$2a$10$hash3', 'ADMIN', JSON_ARRAY());

-- Hotels
INSERT INTO Hotel (name, address, contact, city, ownerId)
VALUES
  ('Grand Palace', '123 Main St', '1234567890', 'Delhi', 2),
  ('Sea View', '456 Beach Rd', '9876543210', 'Chennai', 2);

select * from room;
-- Rooms
INSERT INTO Room (roomNo, hotelId, roomType, pricePerNight, capacity, isAvailable)
VALUES
  (101, 1, 'AC', 3000, 2, TRUE),
  (102, 1, 'NON_AC', 2000, 2, TRUE),
  (201, 2, 'AC', 3500, 3, FALSE);

-- Reservations
INSERT INTO Reservation (userId, roomNo, hotelId, checkInDate, checkOutDate, totalPrice, guests, status, paymentMethod, isPaid)
VALUES
  (9, 101, 1, '2025-11-20 14:00:00', '2025-11-22 12:00:00', 6000, 2, 'CONFIRMED', 'ONLINE', TRUE),
  (9, 102, 1, '2025-12-01 14:00:00', '2025-12-03 12:00:00', 4000, 2, 'PENDING', 'CARD', FALSE);

-- Payments (empty, as per schema)


-- SELECT query
SELECT * FROM User WHERE email = ?;

INSERT INTO User (username, email, password, role, recentSearchCities) VALUES (?, ?, ?, ?, ?);

-- get user profile by id 
SELECT id, username, email, role, recentSearchCities, createdAt FROM User WHERE id = ?;


SELECT * FROM Hotel WHERE ownerId = ?;
SELECT * FROM Reservation WHERE userId = ?;

-- user data
UPDATE User SET username = ?, email = ?, password = ? WHERE id = ?;


-- Hotel Services Query
-- insert new Hotel
INSERT INTO Hotel (ownerId, name, contact, address, city) VALUES (?, ?, ?, ?, ?);

-- Get new Hotel created by owner
SELECT h.*, u.username as ownerUsername FROM Hotel h INNER JOIN User u ON h.ownerId = u.id WHERE h.id = ?;

-- Fetch all hotel with all rooms in each hotel -- group by id
SELECT h.*, 
        COALESCE(
          JSON_ARRAYAGG(
            IF(r.roomNo IS NOT NULL,
              JSON_OBJECT('roomNo', r.roomNo, 'roomType', r.roomType, 'pricePerNight', r.pricePerNight, 'capacity', r.capacity, 'isAvailable', r.isAvailable),
              NULL)
          ), JSON_ARRAY()
        ) as rooms
       FROM Hotel h LEFT JOIN Room r ON h.id = r.hotelId
       GROUP BY h.id;
       
       
-- Get Hotels By City Name
SELECT h.*, JSON_ARRAYAGG(
        IF(r.roomNo IS NOT NULL,
          JSON_OBJECT('roomNo', r.roomNo, 'roomType', r.roomType, 'pricePerNight', r.pricePerNight, 'capacity', r.capacity, 'isAvailable', r.isAvailable),
          NULL)
      ) as rooms
       FROM Hotel h LEFT JOIN Room r ON h.id = r.hotelId
       WHERE h.city = ?
       GROUP BY h.id;

-- Get Hotel By ID

SELECT h.*, JSON_ARRAYAGG(
        IF(r.roomNo IS NOT NULL,
          JSON_OBJECT('roomNo', r.roomNo, 'roomType', r.roomType, 'pricePerNight', r.pricePerNight, 'capacity', r.capacity, 'isAvailable', r.isAvailable),
          NULL)
      ) as rooms
       FROM Hotel h LEFT JOIN Room r ON h.id = r.hotelId
       WHERE h.id = ?
       GROUP BY h.id;

--  Deleting hotel
-- Delete rooms first due to foreign key constraints
DELETE FROM Room WHERE hotelId = ?;
-- then hotel
DELETE FROM Hotel WHERE id = ?;


-- RESERVATION QUERIES

-- inserting data
INSERT INTO Reservation (userId, hotelId, roomNo, guests, checkInDate, checkOutDate, totalPrice) VALUES (9, 5, 1,5, '2025-11-20 14:00:00', '2025-11-22 12:00:00', 6000, 2, 'CONFIRMED', 'ONLINE', TRUE);

-- Fetching reservation data
SELECT r.*, rm.roomType, rm.pricePerNight FROM Reservation r INNER JOIN Room rm ON r.roomNo = rm.roomNo AND r.hotelId = rm.hotelId WHERE r.id = ?;


-- ROOM SERVICES
-- inserting data
INSERT INTO Room (hotelId, roomNo, capacity, pricePerNight, roomType, isAvailable) VALUES (?, ?, ?, ?, ?, ?);
-- getting reservation details for rooms
SELECT r.*, h.name as hotelName FROM Room r INNER JOIN Hotel h ON r.hotelId = h.id WHERE r.hotelId = ? AND r.roomNo = ?;

-- update room
UPDATE Room SET isAvailable = true WHERE hotelId = ? AND roomNo = ?;


select * from room;
select * from user;
select * from hotel;
select * from reservation;









       
       



