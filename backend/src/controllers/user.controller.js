const userService = require('../services/user.service')

exports.addUser = async(req,res)=>{
    try {
        const {username,email,role} = req.body;
        const user = await userService.addUser(username,email,role);
        res.status(201).json(user);
        
        
    } catch (error) {
        res.status(400).json({error: error.message});
    }
}