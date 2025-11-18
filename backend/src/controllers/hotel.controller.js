const hotelService = require("../services/hotel.service");

exports.addHotel = async(req,res)=>{
    try {
        const {ownerId,name,contact,address,city} = req.body;
        const hotel = await hotelService.addHotel(ownerId,name,contact,address,city);
        res.status(201).json(hotel);
        
        
    } catch (error) {
        res.status(400).json({error: error.message});
    }
}

exports.getAllHotel = async(req,res)=>{
    try {
      
        const hotels = await hotelService.getAllHotels();
        res.status(201).json(hotels);
        
        
    } catch (error) {
        res.status(400).json({error: error.message});
    }
}

exports.getHotelByCity = async(req,res)=>{
    try {
        const {city} = req.body
        const hotel = await hotelService.getHotelByCity(city);
        res.status(201).json(hotel);
        
        
    } catch (error) {
        res.status(400).json({error: error.message});
    }
}
exports.getHotelById = async(req,res) =>{
    try {
        const id =  req.params.id;
        const hotel = await hotelService.getHotelById(id);
        res.status(201).json(hotel);
    } catch (error) {
          res.status(400).json({error: error.message});
    }
}

exports.deleteHotel = async(req,res)=>{
    try {
        const id = req.params.id;
        const hotel = await hotelService.deleteHotel(id)
        res.status(201).json(hotel);
        
        
    } catch (error) {
        res.status(400).json({error: error.message});
    }
}


