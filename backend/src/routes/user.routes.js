const express = require("express");

const userController  = require("../controllers/user.controller")

const router = express.Router();

router.post('/add-user',userController.addUser);

module.exports = router;
 