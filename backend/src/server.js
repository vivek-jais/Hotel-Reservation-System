require("dotenv").config();
const express  = require("express");
const cors = require('cors')
const userRoutes = require('./routes/user.routes')
const hotelRoutes = require("./routes/hotel.routes")
const roomRoutes = require("./routes/room.routes")
const authRoutes = require("./routes/auth.routes")
const reservationRoutes = require('./routes/reservation.routes')
const app = express();
app.use(cors())
app.use(express.json());
app.use('/api/user',userRoutes);
app.use('/api/hotel',hotelRoutes);
app.use('/api/room',roomRoutes);
app.use('/api/reservation',reservationRoutes);
app.use('/api/auth',authRoutes);


const PORT = process.env.PORT || 5000;

app.listen(PORT,()=>console.log("Server is running at PORT 5000"));



