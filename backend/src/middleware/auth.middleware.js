const jwt = require('jsonwebtoken')

function authenticate(req, res, next) {
    const authHeader = req.headers.authorization
    console.log("authHeader : ", authHeader)

    if (!authHeader || !authHeader.startsWith('Bearer ')) {
        return res.status(401).json({ message: 'No token provided' })
    }

    const token = authHeader.split(' ')[1]
    console.log("token : ", token)

    try {
        const decoded = jwt.verify(token, process.env.JWT_SECRET)
        console.log("decoded : ", decoded)
        req.user = decoded
        console.log("req.user : ", decoded)
        next()
    } catch (err) {
        return res.status(401).json({ message: 'Invalid or expired token' })
    }
}

// ตรวจ role — ใช้แบบนี้: authorize('admin', 'manager')
function authorize(...roles) {
    return (req, res, next) => {
        if (!roles.includes(req.user.role)) {
            return res.status(403).json({ message: 'Forbidden' })
        }
        next()
    }
}

module.exports = { authenticate, authorize }