const authService = require("../services/auth.service");

// @desc Register new user (USER or ADMIN with invite token)
// @route POST /api/auth/register
// @access Public
const registerUser = async (req, res) => {
  try {
    const user = await authService.registerUserService(req.body);
    res.status(201).json(user);
  } catch (error) {
    if (error.status) {
      res.status(error.status).json({ message: error.message });
    } else {
      res.status(400).json({ message: error.message });
    }
  }
};

// @desc Login user
// @route POST /api/auth/login
// @access Public
const loginUser = async (req, res) => {
  try {
    const user = await authService.loginUserService(req.body);
    res.json(user);
  } catch (error) {
    res.status(401).json({ message: error.message });
  }
};

// @desc Get user profile
// @route GET /api/auth/profile
// @access Private
const getUserProfile = async (req, res) => {
  try {
    const user = await authService.getUserProfileService(req.user.id);
    res.json(user);
  } catch (error) {
    res.status(404).json({ message: error.message });
  }
};

// @desc Update user profile
// @route PUT /api/auth/profile
// @access Private
const updateUserProfile = async (req, res) => {
  try {
    const user = await authService.updateUserProfileService(req.user.id, req.body);
    res.json(user);
  } catch (error) {
    res.status(400).json({ message: error.message });
  }
};

module.exports = {
  registerUser,
  loginUser,
  getUserProfile,
  updateUserProfile,
};
