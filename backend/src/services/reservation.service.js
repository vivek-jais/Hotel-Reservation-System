const pool = require('../db/db');

async function addReservation(userId, hotelId, roomNo, guests, checkInDate, checkOutDate, totalPrice, status = 'PENDING', paymentMethod = 'ONLINE', isPaid = false) {
    try {
        // Normalize date/time values to MySQL DATETIME format: 'YYYY-MM-DD HH:MM:SS'
        const formatToMySQL = (d) => {
            if (!d) return null;
            const dt = new Date(d);
            if (Number.isNaN(dt.getTime())) throw new Error(`Invalid date: ${d}`);
            return dt.toISOString().slice(0, 19).replace('T', ' ');
        };

        const ci = formatToMySQL(checkInDate);
        const co = formatToMySQL(checkOutDate);

        // Insert reservation including optional status/payment info so frontend-provided fields are stored
        const [result] = await pool.query(
            'INSERT INTO Reservation (userId, hotelId, roomNo, guests, checkInDate, checkOutDate, totalPrice, status, paymentMethod, isPaid) VALUES (?, ?, ?, ?, ?, ?, ?, ?, ?, ?)',
            [userId, hotelId, roomNo, guests, ci, co, totalPrice, status, paymentMethod, isPaid]
        );

        // Fetch the newly created reservation with room info
        const [rows] = await pool.query(
            `SELECT r.*, rm.roomType, rm.pricePerNight FROM Reservation r INNER JOIN Room rm ON r.roomNo = rm.roomNo AND r.hotelId = rm.hotelId WHERE r.id = ?`,
            [result.insertId]
        );
        return rows[0];
    } catch (error) {
        console.error('reservation.service.addReservation error:', error);
        throw error;
    }
}

module.exports = { addReservation };