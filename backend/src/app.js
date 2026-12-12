import express from 'express';
import orderRoutes from './routes/orderRoutes'

const app = express();

// Allow the server to parse JSON request bodies.
app.use(express.json());

// Test endpoint.
app.get('/health', (req, res) => {
  res.status(200).json({ status: 'OK' });
});

// Application Routes
app.use('/api/orders', orderRoutes)

export default app