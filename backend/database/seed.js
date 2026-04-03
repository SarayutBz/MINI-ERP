require('dotenv').config()
const bcrypt = require('bcryptjs')
const db = require('../src/config/db')

async function seed() {
    const password = await bcrypt.hash('admin1234', 10)

    await db.query(`
    INSERT INTO users (username, password, full_name, role)
    VALUES
      ('admin', ?, 'Administrator', 'admin'),
      ('manager', ?, 'Manager User', 'manager'),
      ('staff', ?, 'Staff User', 'staff')
    ON DUPLICATE KEY UPDATE username = username
  `, [password, password, password])

    console.log('Seed completed!')
    process.exit(0)
}

seed().catch(err => { console.error(err); process.exit(1) })