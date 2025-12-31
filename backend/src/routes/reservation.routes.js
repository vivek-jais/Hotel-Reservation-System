const express = require("express");
const reservationController = require("../controllers/reservation.controller");
const { protect } = require("../middlewares/authMiddleware");

const router = express.Router();

router.post('/book-room', protect, reservationController.addReservation);

module.exports = router