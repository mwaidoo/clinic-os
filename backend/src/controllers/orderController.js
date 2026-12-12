import * as orderService from '../services/orderService'

export async function handleGetOrders() {
    try {
    const todos = await findAllTodos();
    res.status(200).json(todos);
  } catch (error) {
    next(error);
  }
}