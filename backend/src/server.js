// Import environment variables, app, and database connection.
import 'dotenv/config';
import app from './app.js';
import { testConnection } from './config/db.js';

// Start server.
const startServer = async () => {
  try {
    await testConnection();

    const PORT = process.env.PORT || 3000
    app.listen(PORT, () => {
      console.log(`Server listening on port ${PORT}`);
    });
  } catch (error) {
    console.error('Failed to connect:', error.message);
    process.exit(1);
  }
};

startServer();