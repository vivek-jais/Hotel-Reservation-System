const express = require("express");
const roomController = require("../controllers/room.controller")
const router = express.Router();

router.post("/add-room",roomController.addRoom);
router.post("/update/:hotelId/:roomId",roomController.updateRoom);
module.exports = router;