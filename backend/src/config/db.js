// Import MySQL connector
import mysql from 'mysql2/promise';

// Create a reusable connection pool
const pool = mysql.createPool({
  host: process.env.DB_HOST || 'localhost',
  port: Number(process.env.DB_PORT) || 3306,
  user: process.env.DB_USER,
  password: process.env.DB_PASSWORD,
  database: process.env.DB_NAME,
  
  waitForConnections: true,
  connectionLimit: 10,
  queueLimit: 0,
});

// Helper function to verify the database connects on startup
export const testConnection = async () => {
  const connection = await pool.getConnection();
  console.log('MySQL connected successfully');
  connection.release(); // Always release the connection back to the pool
};

export default pool;
