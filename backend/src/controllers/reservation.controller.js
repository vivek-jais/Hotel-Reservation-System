const reservationService = require("../services/reservation.service");

exports.addReservation  =async(req,res)=>{
    try{
        console.log('Reservation request body:', req.body);
        // Prefer authenticated user id from middleware. Fall back to body.userId only if not authenticated.
        const authUserId = req.user && req.user.id ? req.user.id : null;
        const {userId: bodyUserId,hotelId,roomNo,guests,checkInDate,checkOutDate,totalPrice,status,paymentMethod,isPaid} = req.body;
        const userId = authUserId || bodyUserId;

        if (!userId) {
            return res.status(400).json({ message: 'userId is required' });
        }
        const newBooking =  await reservationService.addReservation(userId,hotelId,roomNo,guests,checkInDate,checkOutDate,totalPrice,status,paymentMethod,isPaid);
        return res.status(201).json(newBooking);
    }
    catch (error) {
        console.error('Error creating reservation:', error);
        return res.status(500).json({ error: error.message || 'Internal server error' });
    }
}

