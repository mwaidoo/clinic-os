require('dotenv').config();

const express = require('express');

const ordersRoutes = require('./routes/orders');
const referenceRoutes = require('./routes/reference');

const app = express();

// Middleware
app.use(express.json());

// Health check
app.get('/', (req, res) => {
    res.status(200).send('Authorization API is running!');
});

// API routes
app.use('/api/orders', ordersRoutes);

// 404 handler
app.use((req, res) => {
    res.status(404).json({
        error: 'Route not found'
    });
});

// Start server
const PORT = process.env.PORT || 3000;

app.listen(PORT, () => {
    console.log(`Server listening on port ${PORT}`);
});
