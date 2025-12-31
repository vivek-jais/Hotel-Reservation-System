const pool = require('../db/db');

async function addHotel(ownerId, name, contact, address, city) {
  try {
    const [result] = await pool.query(
      'INSERT INTO Hotel (ownerId, name, contact, address, city) VALUES (?, ?, ?, ?, ?)',
      [ownerId, name, contact, address, city]
    );
    // Fetch the newly created hotel with owner info
    const [rows] = await pool.query(
      `SELECT h.*, u.username as ownerUsername FROM Hotel h INNER JOIN User u ON h.ownerId = u.id WHERE h.id = ?`,
      [result.insertId]
    );
    return rows[0];
  } catch (error) {
    console.error(error);
    throw error;
  }
}

async function getAllHotels() {
  try {
    const [hotels] = await pool.query(
      `SELECT h.*, 
        COALESCE(
          JSON_ARRAYAGG(
            IF(r.roomNo IS NOT NULL,
              JSON_OBJECT('roomNo', r.roomNo, 'roomType', r.roomType, 'pricePerNight', r.pricePerNight, 'capacity', r.capacity, 'isAvailable', r.isAvailable),
              NULL)
          ), JSON_ARRAY()
        ) as rooms
       FROM Hotel h LEFT JOIN Room r ON h.id = r.hotelId
       GROUP BY h.id`
    );
    hotels.forEach(h => console.log('Hotel:', h.name, 'rooms raw:', h.rooms));
    return hotels.map(h => {
      let rooms = [];
      if (typeof h.rooms === 'string' && h.rooms) {
        try {
          rooms = JSON.parse(h.rooms).filter(r => r);
        } catch {
          rooms = [];
        }
      } else if (Array.isArray(h.rooms)) {
        rooms = h.rooms.filter(r => r);
      } else if (typeof h.rooms === 'object' && h.rooms !== null) {
        rooms = [h.rooms];
      }
      return { ...h, rooms };
    });
  } catch (e) {
    throw e;
  }
}

async function getHotelByCity(city) {
  try {
    const [hotels] = await pool.query(
      `SELECT h.*, JSON_ARRAYAGG(
        IF(r.roomNo IS NOT NULL,
          JSON_OBJECT('roomNo', r.roomNo, 'roomType', r.roomType, 'pricePerNight', r.pricePerNight, 'capacity', r.capacity, 'isAvailable', r.isAvailable),
          NULL)
      ) as rooms
       FROM Hotel h LEFT JOIN Room r ON h.id = r.hotelId
       WHERE h.city = ?
       GROUP BY h.id`,
      [city]
    );
    if (!hotels.length) {
      throw new Error(`Hotel with city ${city} not found`);
    }
    return hotels.map(h => ({
      ...h,
      rooms: typeof h.rooms === 'string' && h.rooms ? JSON.parse(h.rooms).filter(r => r) : []
    }));
  } catch (e) {
    throw e;
  }
}

async function getHotelById(id) {
  try {
    const [hotels] = await pool.query(
      `SELECT h.*, 
        COALESCE(
          JSON_ARRAYAGG(
            IF(r.roomNo IS NOT NULL,
              JSON_OBJECT('hotelId',hotelId,'roomNo', r.roomNo, 'roomType', r.roomType, 'pricePerNight', r.pricePerNight, 'capacity', r.capacity, 'isAvailable', r.isAvailable),
              NULL)
          ), JSON_ARRAY()
        ) as rooms
       FROM Hotel h LEFT JOIN Room r ON h.id = r.hotelId
       WHERE h.id = ?
       GROUP BY h.id`,
      [id]
    );

    if (!hotels.length) return null;

    const h = hotels[0];
    let rooms = [];
    if (typeof h.rooms === 'string' && h.rooms) {
      try {
        rooms = JSON.parse(h.rooms).filter(r => r);
      } catch (e) {
        rooms = [];
      }
    } else if (Array.isArray(h.rooms)) {
      rooms = h.rooms.filter(r => r);
    } else if (typeof h.rooms === 'object' && h.rooms !== null) {
      rooms = [h.rooms];
    }

    return { ...h, rooms };
  } catch (error) {
    console.error(error);
    throw error;
  }
}



async function deleteHotel(id) {
  try {
    // Delete rooms first due to FK constraint, then hotel
    await pool.query('DELETE FROM Room WHERE hotelId = ?', [id]);
    const [result] = await pool.query('DELETE FROM Hotel WHERE id = ?', [id]);
    return result.affectedRows > 0;
  } catch (e) {
    throw e;
  }
}



module.exports = { addHotel, getAllHotels, getHotelByCity, deleteHotel, getHotelById };