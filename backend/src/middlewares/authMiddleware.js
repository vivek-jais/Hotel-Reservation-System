const jwt = require("jsonwebtoken");
const pool = require("../db/db");

// Protect routes
const protect = async (req, res, next) => {
  let token;

  if (
    req.headers.authorization &&
    req.headers.authorization.startsWith("Bearer")
  ) {
    try {
      token = req.headers.authorization.split(" ")[1];
      const decoded = jwt.verify(token, process.env.JWT_SECRET);

      // Use MySQL instead of Prisma
      const [rows] = await pool.query('SELECT * FROM User WHERE id = ?', [decoded.id]);
      const user = rows[0];
      if (!user) return res.status(401).json({ message: "User not found" });

      req.user = user;
      next();
    } catch (error) {
      return res.status(401).json({ message: "Not authorized, invalid token" });
    }
  } else {
    return res.status(401).json({ message: "No token provided" });
  }
};

// Restrict route access by role
const restrictTo = (...roles) => {
  return (req, res, next) => {
    if (!roles.includes(req.user.role)) {
      return res.status(403).json({ message: "Access denied: insufficient role" });
    }
    next();
  };
};

module.exports = { protect, restrictTo };
