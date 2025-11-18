const pool = require('../db/db');

async function addReservation(userId, hotelId, roomNo, guests, checkInDate, checkOutDate, totalPrice) {
    try {
        const [result] = await pool.query(
            'INSERT INTO Reservation (userId, hotelId, roomNo, guests, checkInDate, checkOutDate, totalPrice) VALUES (?, ?, ?, ?, ?, ?, ?)',
            [userId, hotelId, roomNo, guests, checkInDate, checkOutDate, totalPrice]
        );
        // Fetch the newly created reservation with room info
        const [rows] = await pool.query(
            `SELECT r.*, rm.roomType, rm.pricePerNight FROM Reservation r INNER JOIN Room rm ON r.roomNo = rm.roomNo AND r.hotelId = rm.hotelId WHERE r.id = ?`,
            [result.insertId]
        );
        return rows[0];
    } catch (error) {
        console.error(error);
        throw error;
    }
}

module.exports = { addReservation };