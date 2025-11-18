const pool = require('../db/db');

async function addUser(username, email, role) {
    try {
        const [result] = await pool.query(
            'INSERT INTO User (username, email, role) VALUES (?, ?, ?)',
            [username, email, role]
        );
        // Fetch the newly created user
        const [rows] = await pool.query('SELECT * FROM User WHERE id = ?', [result.insertId]);
        return rows[0];
    } catch (error) {
        console.error(error);
        throw error;
    }
}

module.exports = { addUser };