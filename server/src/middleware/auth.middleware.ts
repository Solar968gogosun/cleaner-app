import { Request, Response, NextFunction } from 'express';
import jwt from 'jsonwebtoken';

const JWT_SECRET = process.env.JWT_SECRET || 'your-secret-key';

export interface AuthRequest extends Request {
  user?: {
    id: string;
    phone: string;
    userType: string;
  };
}

export const authMiddleware = (
  req: AuthRequest,
  res: Response,
  next: NextFunction,
) => {
  try {
    const authHeader = req.headers.authorization;

    if (!authHeader || !authHeader.startsWith('Bearer ')) {
      return res.status(401).json({
        success: false,
        message: '未提供認證 token',
        code: 'AUTH_ERROR',
      });
    }

    const token = authHeader.split(' ')[1];

    const decoded = jwt.verify(token, JWT_SECRET) as {
      id: string;
      phone: string;
      userType: string;
    };

    req.user = decoded;
    next();
  } catch (error) {
    if (error instanceof jwt.TokenExpiredError) {
      return res.status(401).json({
        success: false,
        message: '登入已過期，請重新登入',
        code: 'TOKEN_EXPIRED',
      });
    }

    return res.status(401).json({
      success: false,
      message: '認證失敗',
      code: 'AUTH_ERROR',
    });
  }
};

export const requireWorker = (
  req: AuthRequest,
  res: Response,
  next: NextFunction,
) => {
  if (req.user?.userType !== 'worker') {
    return res.status(403).json({
      success: false,
      message: '此功能僅限清潔工使用',
      code: 'PERMISSION_DENIED',
    });
  }
  next();
};

export const requireClient = (
  req: AuthRequest,
  res: Response,
  next: NextFunction,
) => {
  if (req.user?.userType !== 'client') {
    return res.status(403).json({
      success: false,
      message: '此功能僅限客戶使用',
      code: 'PERMISSION_DENIED',
    });
  }
  next();
};

export const requireVerified = (
  req: AuthRequest,
  res: Response,
  next: NextFunction,
) => {
  if (req.user?.userType === 'worker') {
    // TODO: Check if worker is verified in database
  }
  next();
};
