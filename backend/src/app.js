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

// 404 Handler
app.use((req, res) => {
  res.status(404).json({ message: 'Route not found' });
});

// Global Error Handler
app.use((err, req, res, next) => {
  console.error(err.stack);
  res.status(500).json({ message: 'Internal Server Error' });
});

export default app