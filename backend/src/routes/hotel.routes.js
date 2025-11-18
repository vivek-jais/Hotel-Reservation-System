const express = require("express");
const hotelController = require("../controllers/hotel.controller")
const router = express.Router();

router.post("/add-hotel",hotelController.addHotel);
router.get("/",hotelController.getAllHotel);
router.get("/:id",hotelController.getHotelById);
router.post("/city",hotelController.getHotelByCity);

router.delete("/:id",hotelController.deleteHotel)

module.exports = router;