import * as orderService from "../services/orderService.js";

export async function handleGetOrders(req, res, next) {
  try {
    const orders = await orderService.getAllOrders();
    res.status(200).json(orders);
  } catch (error) {
    next(error);
  }
}
