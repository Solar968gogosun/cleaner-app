import { Router } from 'express';

import { AuthRequest } from '../middleware/auth.middleware';

const router = Router();

router.get('/check-phone/:phone', async (req, res, next) => {
  try {
    const { phone } = req.params;
    // TODO: Check if phone exists in database
    res.json({ success: true, data: { exists: false } });
  } catch (error) {
    next(error);
  }
});

router.get('/profile', async (req: AuthRequest, next) => {
  try {
    res.json({
      success: true,
      data: null,
    });
  } catch (error) {
    next(error);
  }
});

router.patch('/profile', async (req: AuthRequest, next) => {
  try {
    res.json({
      success: true,
      message: '個人檔案已更新',
    });
  } catch (error) {
    next(error);
  }
});

router.patch('/settings', async (req: AuthRequest, next) => {
  try {
    res.json({
      success: true,
      message: '設定已更新',
    });
  } catch (error) {
    next(error);
  }
});

export default router;
