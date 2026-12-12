const express = require('express');
const router = express.Router();

const ordersController = require('../controllers/ordersController');

// GET /api/orders/:id
router.get('/:id', ordersController.getOrderById);

module.exports = router;
