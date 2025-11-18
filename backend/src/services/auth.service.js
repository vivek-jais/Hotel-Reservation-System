const jwt = require("jsonwebtoken");
const bcrypt = require("bcryptjs");
const pool = require("../db/db");

// Generate JWT
const generateToken = (userId, role) => {
	return jwt.sign({ id: userId, role }, process.env.JWT_SECRET, {
		expiresIn: "7d",
	});
};

async function registerUserService({ username, email, password, adminInviteToken }) {
	// Check if user already exists
	const [existingRows] = await pool.query('SELECT * FROM User WHERE email = ?', [email]);
	if (existingRows.length > 0) {
		throw new Error("User already exists");
	}

	// Determine role
	let role = "USER";
	if (
		adminInviteToken &&
		adminInviteToken === process.env.ADMIN_INVITE_TOKEN
	) {
		role = "ADMIN";
	} else if (adminInviteToken && adminInviteToken !== process.env.ADMIN_INVITE_TOKEN) {
		const err = new Error("Invalid admin invite token");
		err.status = 403;
		throw err;
	}

	// Hash password
	const hashedPassword = await bcrypt.hash(password, 10);

	// Create new user
	const [result] = await pool.query(
		'INSERT INTO User (username, email, password, role, recentSearchCities) VALUES (?, ?, ?, ?, ?)',
		[username, email, hashedPassword, role, JSON.stringify([])]
	);
	const userId = result.insertId;
	return {
		id: userId,
		username,
		email,
		role,
		token: generateToken(userId, role),
	};
}

async function loginUserService({ email, password }) {
	const [rows] = await pool.query('SELECT * FROM User WHERE email = ?', [email]);
	if (rows.length === 0) {
		throw new Error("Invalid email or password");
	}
	const user = rows[0];
	const isMatch = await bcrypt.compare(password, user.password);
	if (!isMatch) {
		throw new Error("Invalid email or password");
	}
	return {
		id: user.id,
		username: user.username,
		email: user.email,
		role: user.role,
		token: generateToken(user.id, user.role),
	};
}

async function getUserProfileService(userId) {
	// Get user info
	const [users] = await pool.query('SELECT id, username, email, role, recentSearchCities, createdAt FROM User WHERE id = ?', [userId]);
	if (users.length === 0) throw new Error("User not found");
	const user = users[0];
	// Get hotels owned
	const [hotels] = await pool.query('SELECT * FROM Hotel WHERE ownerId = ?', [userId]);
	// Get reservations
	const [reservations] = await pool.query('SELECT * FROM Reservation WHERE userId = ?', [userId]);
	return {
		...user,
		hotels,
		reservations,
		recentSearchCities: Array.isArray(user.recentSearchCities)
		  ? user.recentSearchCities
		  : (user.recentSearchCities
		      ? JSON.parse(user.recentSearchCities)
		      : []),
	};
}

async function updateUserProfileService(userId, { username, email, password }) {
	// Get user
	const [users] = await pool.query('SELECT * FROM User WHERE id = ?', [userId]);
	if (users.length === 0) throw new Error("User not found");
	const user = users[0];
	const updatedData = {
		username: username || user.username,
		email: email || user.email,
		password: user.password,
	};
	if (password) {
		updatedData.password = await bcrypt.hash(password, 10);
	}
	await pool.query(
		'UPDATE User SET username = ?, email = ?, password = ? WHERE id = ?',
		[updatedData.username, updatedData.email, updatedData.password, userId]
	);
	return {
		id: userId,
		username: updatedData.username,
		email: updatedData.email,
		role: user.role,
		token: generateToken(userId, user.role),
	};
}

module.exports = {
	registerUserService,
	loginUserService,
	getUserProfileService,
	updateUserProfileService,
};
