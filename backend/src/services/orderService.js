const pool = require('../config/db');

const getOrderById = async (orderId) => {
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

    return rows.length > 0 ? rows[0] : null;
};

module.exports = {
    getOrderById
};
