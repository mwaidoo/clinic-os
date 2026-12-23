import pool from "../config/db.js";

export async function getAllOrders() {
  const [rows] = await pool.query(`
    SELECT *
    FROM medical_order
    LEFT JOIN patient
      ON medical_order.patient_id = patient.id
    LEFT JOIN order_type
      ON medical_order.order_type_id = order_type.id
    LEFT JOIN urgency
      ON medical_order.urgency_id = urgency.id
    LEFT JOIN service_location
      ON medical_order.service_location_id = service_location.id
    LEFT JOIN authorization_status
      ON medical_order.authorization_status_id = authorization_status.id
    LEFT JOIN completion_status
      ON medical_order.completion_status_id = completion_status.id
    LEFT JOIN provider AS ordering_provider
      ON medical_order.ordering_provider_id = ordering_provider.id
    LEFT JOIN provider AS rendering_provider
      ON medical_order.rendering_provider_id = rendering_provider.id
  `);
  return rows;
}
