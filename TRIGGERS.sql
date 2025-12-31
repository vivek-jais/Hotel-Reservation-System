DELIMITER $$

CREATE TRIGGER room_unavailable_on_insert
AFTER INSERT ON Reservation
FOR EACH ROW
BEGIN
    IF NEW.status = 'CONFIRMED' THEN
        UPDATE Room
        SET isAvailable = FALSE
        WHERE roomNo = NEW.roomNo
          AND hotelId = NEW.hotelId;
    END IF;
END $$

DELIMITER ;

DELIMITER $$

CREATE TRIGGER free_room_on_insert
AFTER INSERT ON Reservation
FOR EACH ROW
BEGIN
    IF NEW.status IN ('COMPLETED', 'CANCELLED') THEN
        UPDATE Room
        SET isAvailable = TRUE
        WHERE roomNo = NEW.roomNo
          AND hotelId = NEW.hotelId;
    END IF;
END $$

DELIMITER ;



SHOW TRIGGERS;
DROP TRIGGER IF EXISTS mark_room_unavailable_on_confirm;


DELIMITER $$

CREATE TRIGGER auto_payment_on_insert
AFTER INSERT ON Reservation
FOR EACH ROW
BEGIN
    IF NEW.status = 'CONFIRMED' THEN
        INSERT INTO Payments (
            reservationId,
            userId,
            hotelId,
            amount,
            paymentMethod,
            paymentStatus,
            transactionId
        ) VALUES (
            NEW.id,
            NEW.userId,
            NEW.hotelId,
            NEW.totalPrice,
            NEW.paymentMethod,
            'PENDING',
            CONCAT('TXN', UNIX_TIMESTAMP(NOW()), NEW.id)
        );
    END IF;
END $$

DELIMITER ;



