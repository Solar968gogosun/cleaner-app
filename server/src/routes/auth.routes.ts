import { Router } from 'express';
import { body, validationResult } from 'express-validator';
import bcrypt from 'bcryptjs';
import jwt from 'jsonwebtoken';
import { v4 as uuidv4 } from 'uuid';

import { AuthRequest, authMiddleware } from '../middleware/auth.middleware';
import { logger } from '../utils/logger';

const router = Router();

const JWT_SECRET = process.env.JWT_SECRET || 'your-secret-key';
const JWT_EXPIRES_IN = '7d';

router.post(
  '/register',
  [
    body('phone').isMobilePhone('zh-TW').withMessage('請輸入正確的手機號碼'),
    body('password')
      .isLength({ min: 8 })
      .withMessage('密碼長度至少 8 個字元')
      .matches(/^(?=.*[A-Z])(?=.*[a-z])(?=.*[0-9])/)
      .withMessage('密碼必須包含大小寫字母和數字'),
    body('name').notEmpty().withMessage('請輸入姓名'),
    body('userType')
      .isIn(['client', 'worker'])
      .withMessage('使用者類型錯誤'),
  ],
  async (req, res, next) => {
    try {
      const errors = validationResult(req);
      if (!errors.isEmpty()) {
        return res.status(400).json({
          success: false,
          message: errors.array()[0].msg,
          code: 'VALIDATION_ERROR',
        });
      }

      const { phone, password, name, userType } = req.body;

      logger.info(`Register attempt for phone: ${phone}`);

      // TODO: Check if phone exists in database

      const hashedPassword = await bcrypt.hash(password, 12);

      const userId = uuidv4();
      const accessToken = jwt.sign(
        { id: userId, phone, userType },
        JWT_SECRET,
        { expiresIn: JWT_EXPIRES_IN },
      );
      const refreshToken = uuidv4();

      // TODO: Save user to database

      res.status(201).json({
        success: true,
        message: '註冊成功',
        data: {
          accessToken,
          refreshToken,
          expiresIn: JWT_EXPIRES_IN,
          user: {
            id: userId,
            phone,
            name,
            userType,
          },
        },
      });
    } catch (error) {
      next(error);
    }
  },
);

router.post(
  '/login',
  [
    body('phone').isMobilePhone('zh-TW').withMessage('請輸入正確的手機號碼'),
    body('password').notEmpty().withMessage('請輸入密碼'),
  ],
  async (req, res, next) => {
    try {
      const errors = validationResult(req);
      if (!errors.isEmpty()) {
        return res.status(400).json({
          success: false,
          message: errors.array()[0].msg,
          code: 'VALIDATION_ERROR',
        });
      }

      const { phone, password } = req.body;

      logger.info(`Login attempt for phone: ${phone}`);

      // TODO: Find user by phone
      // TODO: Compare password with bcrypt

      const userId = uuidv4();
      const accessToken = jwt.sign(
        { id: userId, phone, userType: 'client' },
        JWT_SECRET,
        { expiresIn: JWT_EXPIRES_IN },
      );
      const refreshToken = uuidv4();

      res.json({
        success: true,
        message: '登入成功',
        data: {
          accessToken,
          refreshToken,
          expiresIn: JWT_EXPIRES_IN,
          user: {
            id: userId,
            phone,
          },
        },
      });
    } catch (error) {
      next(error);
    }
  },
);

router.post('/logout', authMiddleware, async (req, res, next) => {
  try {
    // TODO: Invalidate refresh token
    res.json({ success: true, message: '登出成功' });
  } catch (error) {
    next(error);
  }
});

router.post('/refresh', async (req, res, next) => {
  try {
    const { refreshToken } = req.body;

    if (!refreshToken) {
      return res.status(400).json({
        success: false,
        message: '請提供 refresh token',
        code: 'VALIDATION_ERROR',
      });
    }

    // TODO: Verify refresh token in database

    const newAccessToken = jwt.sign(
      { id: 'userId', phone: '0912345678', userType: 'client' },
      JWT_SECRET,
      { expiresIn: JWT_EXPIRES_IN },
    );

    res.json({
      success: true,
      data: {
        accessToken: newAccessToken,
        refreshToken: uuidv4(),
        expiresIn: JWT_EXPIRES_IN,
      },
    });
  } catch (error) {
    next(error);
  }
});

router.get('/me', authMiddleware, async (req: AuthRequest, res, next) => {
  try {
    // TODO: Get user from database
    res.json({
      success: true,
      data: {
        id: req.user?.id,
        phone: req.user?.phone,
        userType: req.user?.userType,
      },
    });
  } catch (error) {
    next(error);
  }
});

router.post('/send-verification-code', async (req, res, next) => {
  try {
    const { phone } = req.body;

    // TODO: Send SMS verification code via Twilio
    const code = Math.floor(100000 + Math.random() * 900000).toString();

    logger.info(`Verification code for ${phone}: ${code}`);

    // TODO: Store code in Redis with 5 min expiry

    res.json({
      success: true,
      message: '驗證碼已發送',
    });
  } catch (error) {
    next(error);
  }
});

router.post('/verify-phone', async (req, res, next) => {
  try {
    const { phone, code } = req.body;

    // TODO: Verify code from Redis

    res.json({
      success: true,
      message: '手機驗證成功',
    });
  } catch (error) {
    next(error);
  }
});

export default router;
