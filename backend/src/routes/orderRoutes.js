import express from 'express';
import { handleGetOrders } from '../controllers/orderController.js';

export const router = express.Router();

router.get('/', handleGetOrders);

export default router;
