
const express = require('express');
const pool = require('./db');

const app = express();

// Allow the server to parse JSON request bodies.
app.use(express.json());

// Test endpoint.
app.get('/', (req, res) => {
    res.send('Authorization API is running!');
});

// Get all order types.
app.get('/api/order-types', async (req, res) => {
    try {
        const [rows] = await pool.execute(
            'SELECT id, code, name, description FROM order_type'
        );

        res.json(rows);

    } catch (error) {
        console.error('Database query failed:', error.message);

        res.status(500).json({
            error: 'Internal server error'
        });
    }
});

// Start server.
const PORT = process.env.PORT || 3000;

app.listen(PORT, () => {
    console.log(`Server listening on port ${PORT}`);
});


app.get('/api/orders/:id', async (req, res) => {
    try {
        const orderId = Number(req.params.id);

        if (!Number.isInteger(orderId) || orderId <= 0) {
            return res.status(400).json({
                error: 'Invalid order ID'
            });
        }

        const [rows] = await pool.execute(
            `SELECT
                id,
                patient_id,
                urgency_id,
                type_id,
                npi_ordering,
                npi_rendering,
                created_at,
                target_date,
                expires_on
             FROM medical_order
             WHERE id = ?`,
            [orderId]
        );

        if (rows.length === 0) {
            return res.status(404).json({
                error: 'Order not found'
            });
        }

        res.json(rows[0]);

    } catch (error) {
        console.error(error.message);

        res.status(500).json({
            error: 'Internal server error'
        });
    }
});
