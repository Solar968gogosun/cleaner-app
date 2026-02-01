import { Router } from 'express';

const router = Router();

router.get('/:orderId', async (req, res, next) => {
  try {
    const { orderId } = req.params;
    res.json({
      success: true,
      data: [],
    });
  } catch (error) {
    next(error);
  }
});

router.post('/:orderId/messages', async (req, res, next) => {
  try {
    res.json({
      success: true,
      message: '訊息已發送',
    });
  } catch (error) {
    next(error);
  }
});

export default router;
