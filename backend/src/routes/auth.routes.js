const router = require('express').Router()
const { body, validationResult } = require('express-validator')
const { login, me } = require('../controllers/auth.controller')
const { authenticate } = require('../middleware/auth.middleware')

// Validation middleware
const loginValidation = [
  body('username').trim().notEmpty().withMessage('Username is required'),
  body('password').notEmpty().withMessage('Password is required'),
  (req, res, next) => {
    const errors = validationResult(req)
    if (!errors.isEmpty()) {
      return res.status(400).json({ errors: errors.array() })
    }
    next()
  }
]

router.post('/login', loginValidation, login)
router.post('/logout', (req, res) => res.json({ message: 'Logged out' }))
router.get('/me', authenticate, me)

module.exports = router