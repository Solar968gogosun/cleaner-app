import { Request, Response, NextFunction } from 'express';

export interface ApiError extends Error {
  statusCode?: number;
  code?: string;
  details?: any;
}

export const errorHandler = (
  err: ApiError,
  req: Request,
  res: Response,
  next: NextFunction,
) => {
  const statusCode = err.statusCode || 500;
  const code = err.code || 'SERVER_ERROR';

  logger.error(`[${req.method}] ${req.path} - ${err.message}`, {
    stack: err.stack,
    code,
  });

  res.status(statusCode).json({
    success: false,
    message: getErrorMessage(code),
    code,
    details: err.details,
  });
};

function getErrorMessage(code: string): string {
  const messages: Record<string, string> = {
    VALIDATION_ERROR: '輸入資料驗證失敗',
    AUTH_ERROR: '認證失敗，請重新登入',
    TOKEN_EXPIRED: '登入已過期，請重新登入',
    PERMISSION_DENIED: '權限不足',
    NOT_FOUND: '找不到請求的資源',
    CONFLICT: '資源衝突',
    RATE_LIMIT: '請求太頻繁，請稍後再試',
    SERVER_ERROR: '伺服器錯誤，請稍後再試',
    NETWORK_ERROR: '網路連線失敗，請檢查網路',
    UNKNOWN_ERROR: '發生未知錯誤',
  };
  return messages[code] || '發生未知錯誤';
}
