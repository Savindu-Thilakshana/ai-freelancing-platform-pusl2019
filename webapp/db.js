

require('dotenv').config();
const sql = require('mssql');

const config = {
  user: process.env.DB_USER,
  password: process.env.DB_PASSWORD,
  server: process.env.DB_SERVER || 'localhost',
  port: parseInt(process.env.DB_PORT || '1433', 10),
  database: process.env.DB_NAME || 'AIFreelancingDB',
  options: { encrypt: false, trustServerCertificate: true }
};

let poolPromise = null;


function getPool() {
  if (!poolPromise) {
    poolPromise = new sql.ConnectionPool(config).connect().catch(err => {
      poolPromise = null;
      throw err;
    });
  }
  return poolPromise;
}


const wrap = fn => (req, res, next) => fn(req, res, next).catch(next);

module.exports = { sql, getPool, wrap };
