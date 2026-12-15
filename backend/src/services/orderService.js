import pool from '../config/db.js'

export async function getAllOrders() {
    const [rows] = await pool.query(
        `SELECT
            id,
            patient_id,
            order_type_id,
            urgency_id,
            ordering_npi,
            rendering_npi,
            service_location_id,
            created_at,
            updated_at,
            encounter_date,
            signed_at,
            target_date,
            expiration_date
        FROM medical_order`
    );
    return rows;
}

export const getOrderById = async (orderId) => {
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
