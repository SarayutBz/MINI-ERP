const bcrypt = require('bcryptjs')
const jwt = require('jsonwebtoken')
const db = require('../config/db')

async function login(req, res) {
    try {
        const { username, password } = req.body

        // หา user จาก DB
        const [rows] = await db.query(
            'SELECT * FROM users WHERE username = ? AND is_active = 1',
            [username]
        )

        if (rows.length === 0) {
            return res.status(401).json({ message: 'Invalid username or password' })
        }

        const user = rows[0]

        // ตรวจ password
        const isMatch = await bcrypt.compare(password, user.password)
        if (!isMatch) {
            return res.status(401).json({ message: 'Invalid username or password' })
        }

        // สร้าง JWT
        const token = jwt.sign(
            { id: user.id, username: user.username, role: user.role },
            process.env.JWT_SECRET,
            { expiresIn: process.env.JWT_EXPIRES_IN || '8h' }
        )

        res.json({
            token,
            user: {
                id: user.id,
                username: user.username,
                full_name: user.full_name,
                role: user.role,
            }
        })
    } catch (err) {
        console.error(err)
        res.status(500).json({ message: 'Internal server error' })
    }
}

async function me(req, res) {
    // req.user มาจาก auth middleware
    const [rows] = await db.query(
        'SELECT id, username, full_name, role FROM users WHERE id = ?',
        [req.user.id]
    )
    if (rows.length === 0) return res.status(404).json({ message: 'User not found' })
    res.json(rows[0])
}

module.exports = { login, me }