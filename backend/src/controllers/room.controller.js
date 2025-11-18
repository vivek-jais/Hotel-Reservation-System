const roomService = require("../services/room.service")
exports.addRoom = async(req,res)=>{
    try {
        const {hotelId,roomNo,capacity,pricePerNight,roomType,isAvailable} = req.body;
        const room = await roomService.addRoom(hotelId,roomNo,capacity,pricePerNight,roomType,isAvailable);
        res.status(201).json(room);
        
        
    } catch (error) {
        res.status(400).json({error: error.message});
    }
}


exports.updateRoom  = async(req,res)=>{
    try {
        const hotelId = req.params.hotelId;
    const roomId = req.params.roomId;
        const updateData  = req.body;
        const updatedRoom = await roomService.updateRoom(hotelId,roomId,updateData);
        res.status(201).json(updatedRoom);
    } catch (error) {
         res.status(400).json({error: error.message});
    }
}
