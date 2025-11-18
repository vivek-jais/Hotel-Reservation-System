const express = require("express");
const reservationController = require("../controllers/reservation.controller");

const router = express.Router();

router.post('/book-room',reservationController.addReservation);

module.exports = router