import { Router } from 'express';
import { body, query, validationResult } from 'express-validator';

import { AuthRequest } from '../middleware/auth.middleware';
import { logger } from '../utils/logger';

const router = Router();

router.get('/', async (req: AuthRequest, next) => {
  try {
    const { status, page = 1, limit = 20 } = req.query;

    // TODO: Fetch orders from database
    res.json({
      success: true,
      data: [],
      pagination: {
        page: Number(page),
        limit: Number(limit),
        total: 0,
      },
    });
  } catch (error) {
    next(error);
  }
});

router.get('/available', async (req: AuthRequest, next) => {
  try {
    const { latitude, longitude, serviceType, page = 1, limit = 20 } = req.query;

    // TODO: Fetch available orders based on location and filters
    logger.info(`Fetching available orders for worker`);

    res.json({
      success: true,
      data: [],
      pagination: {
        page: Number(page),
        limit: Number(limit),
        total: 0,
      },
    });
  } catch (error) {
    next(error);
  }
});

router.get('/:id', async (req: AuthRequest, next) => {
  try {
    const { id } = req.params;

    // TODO: Fetch order detail
    res.json({
      success: true,
      data: null,
    });
  } catch (error) {
    next(error);
  }
});

router.post(
  '/',
  [
    body('serviceType')
      .isIn(['hourly', 'deep', 'maintenance', 'annual', 'organizing'])
      .withMessage('服務類型錯誤'),
    body('address').notEmpty().withMessage('請輸入地址'),
    body('scheduledDate').isISO8601().withMessage('請輸入正確的日期格式'),
    body('scheduledTime').notEmpty().withMessage('請輸入時間'),
    body('estimatedHours')
      .isInt({ min: 1, max: 12 })
      .withMessage('服務時數需為 1-12 小時'),
  ],
  async (req: AuthRequest, next) => {
    try {
      const errors = validationResult(req);
      if (!errors.isEmpty()) {
        return res.status(400).json({
          success: false,
          message: errors.array()[0].msg,
          code: 'VALIDATION_ERROR',
        });
      }

      logger.info(`Creating order for user: ${req.user?.id}`);

      // TODO: Create order in database
      // TODO: Send push notification to nearby workers

      res.status(201).json({
        success: true,
        message: '訂單已發布',
        data: {
          orderId: 'order_abc123',
          orderNumber: 'ORD-20240201-001',
        },
      });
    } catch (error) {
      next(error);
    }
  },
);

router.post('/:id/accept', async (req: AuthRequest, next) => {
  try {
    const { id } = req.params;

    logger.info(`Worker ${req.user?.id} accepting order: ${id}`);

    // TODO: Accept order and update status
    // TODO: Send notification to client

    res.json({
      success: true,
      message: '接單成功',
    });
  } catch (error) {
    next(error);
  }
});

router.patch('/:id/status', async (req: AuthRequest, next) => {
  try {
    const { id } = req.params;
    const { status } = req.body;

    // TODO: Update order status
    // TODO: Trigger status change events

    res.json({
      success: true,
      message: '訂單狀態已更新',
    });
  } catch (error) {
    next(error);
  }
});

router.post('/:id/review', async (req: AuthRequest, next) => {
  try {
    const { id } = req.params;
    const { rating, comment } = req.body;

    // TODO: Submit review
    // TODO: Update worker rating

    res.json({
      success: true,
      message: '評價已提交',
    });
  } catch (error) {
    next(error);
  }
});

export default router;
