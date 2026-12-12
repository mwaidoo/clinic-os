import express from 'express';
import * as ordersController  from '../controllers/orderController';

export const router = express.Router();

router.get('/', handleGetOrders);

