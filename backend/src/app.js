import express from 'express';

const app = express();

// Allow the server to parse JSON request bodies.
app.use(express.json());

// Test endpoint.
app.get('/health', (req, res) => {
  res.status(200).json({ status: 'OK' });
});

// Application Routes


export default app