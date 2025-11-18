const pool = require('../db/db');

async function addRoom(hotelId, roomNo, capacity, pricePerNight, roomType, isAvailable) {
  try {
    await pool.query(
      'INSERT INTO Room (hotelId, roomNo, capacity, pricePerNight, roomType, isAvailable) VALUES (?, ?, ?, ?, ?, ?)',
      [hotelId, roomNo, capacity, pricePerNight, roomType, isAvailable]
    );
    // Fetch the newly created room with hotel info
    const [rows] = await pool.query(
      `SELECT r.*, h.name as hotelName FROM Room r INNER JOIN Hotel h ON r.hotelId = h.id WHERE r.hotelId = ? AND r.roomNo = ?`,
      [hotelId, roomNo]
    );
    return rows[0];
  } catch (error) {
    console.error('Error adding room:', error);
    throw error;
  }
}

async function updateRoom(hotelId, roomNo, updateData) {
  try {
    // Build SET clause dynamically
    const fields = Object.keys(updateData);
    const values = Object.values(updateData);
    if (!fields.length) throw new Error('No update fields provided');
    const setClause = fields.map(f => `${f} = ?`).join(', ');
    const [result] = await pool.query(
      `UPDATE Room SET ${setClause} WHERE hotelId = ? AND roomNo = ?`,
      [...values, hotelId, roomNo]
    );
    if (result.affectedRows === 0) {
      throw new Error(`Room ${roomNo} not found in hotel ${hotelId}`);
    }
    // Return updated room
    const [rows] = await pool.query(
      `SELECT r.*, h.name as hotelName FROM Room r INNER JOIN Hotel h ON r.hotelId = h.id WHERE r.hotelId = ? AND r.roomNo = ?`,
      [hotelId, roomNo]
    );
    return rows[0];
  } catch (error) {
    console.error('Error updating room:', error);
    throw error;
  }
}

module.exports = { addRoom, updateRoom };
