import { Router } from 'express';

import { requireWorker } from '../middleware/auth.middleware';

const router = Router();

router.get('/earnings', requireWorker, async (req, res, next) => {
  try {
    res.json({
      success: true,
      data: {
        balance: 0,
        pendingAmount: 0,
        totalEarned: 0,
        recentTransactions: [],
      },
    });
  } catch (error) {
    next(error);
  }
});

router.get('/schedule', requireWorker, async (req, res, next) => {
  try {
    res.json({
      success: true,
      data: [],
    });
  } catch (error) {
    next(error);
  }
});

router.patch('/schedule', requireWorker, async (req, res, next) => {
  try {
    res.json({
      success: true,
      message: '排程已更新',
    });
  } catch (error) {
    next(error);
  }
});

router.post('/verification', requireWorker, async (req, res, next) => {
  try {
    res.json({
      success: true,
      message: '認證資料已提交',
    });
  } catch (error) {
    next(error);
  }
});

router.get('/training', requireWorker, async (req, res, next) => {
  try {
    res.json({
      success: true,
      data: [],
    });
  } catch (error) {
    next(error);
  }
});

export default router;
