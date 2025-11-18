const reservationService = require("../services/reservation.service");

exports.addReservation  =async(req,res)=>{

    try{
        const {userId,hotelId,roomNo,guests,checkInDate,checkOutDate,totalPrice} = req.body;
        const newBooking =  await reservationService.addReservation(userId,hotelId,roomNo,guests,checkInDate,checkOutDate,totalPrice);
        res.status(201).json(newBooking);
    }
    catch (error) {
        res.status(400).json({error: error.message});
    }

}

