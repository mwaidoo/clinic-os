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
