# 潔力士 CleanLishi - 專業清潔服務平台

## 品牌定位

**潔力士** 是一個專業、安全、可靠的清潔服務平台，為家庭和商業客戶提供優質的清潔服務，同時為清潔工作者創造穩定的收入來源。

## 核心特色

- **安全機制完善**：身份驗證、GPS定位追蹤、SOS一鍵求救、語音錄音存證、保險保障
- **專業認證系統**：身份證驗證、背景調查、推薦信核查、技能認證
- **智慧派單**：依據位置、評分、專長進行智能配對
- **即時通訊**：雙向溝通、虛擬號碼保護隱私

## 服務類型與定價

| 服務類型 | 內容 | 價格 |
|----------|------|------|
| 鐘點清潔 | 基本打掃，每小時 | 450元起 |
| 深度清潔 | 徹底清潔，含除塵蟎 | 2,000元起 |
| 定期保養 | 冷氣、洗衣機清洗 | 2,500元起 |
| 大掃除 | 年節徹底清潔 | 依面積報價 |
| 收納整理 | 專業收納服務 | 800元起 |

## 專案結構

```
cleaner-app/
├── lib/                          # Flutter 前端
│   ├── core/                     # 核心功能
│   │   ├── constants/            # 常數定義
│   │   ├── error/                # 錯誤處理
│   │   ├── network/              # 網路請求
│   │   └── utils/                # 工具函式
│   ├── features/                 # 功能模組
│   │   ├── auth/                 # 認證功能
│   │   ├── orders/               # 訂單功能
│   │   ├── payment/              # 支付功能
│   │   ├── chat/                 # 即時通訊
│   │   └── sos/                  # 安全功能
│   └── shared/                   # 共用元件
├── server/                       # Node.js 後端
│   └── src/
│       ├── controllers/          # 控制器
│       ├── middleware/           # 中間件
│       ├── models/               # 資料模型
│       ├── routes/               # API 路由
│       ├── services/             # 商業邏輯
│       └── utils/                # 工具函式
└── pubspec.yaml                  # Flutter 依賴配置
```

## 快速開始

### 前端（Flutter）

```bash
# 安裝依賴
flutter pub get

# 執行開發版本
flutter run

# 建構 Android APK
flutter build apk --release

# 建構 iOS IPA
flutter build ios --release
```

### 後端（Node.js）

```bash
cd server

# 安裝依賴
npm install

# 開發模式
npm run dev

# 生產模式
npm run build
npm start
```

## 環境變數

### 前端 (.env)
```
API_URL=https://api.cleanlishi.com/v1
FIREBASE_PROJECT_ID=cleanlishi-app
```

### 後端 (.env)
```
PORT=3000
JWT_SECRET=your-secret-key
MONGODB_URI=mongodb://localhost:27017/cleaner
REDIS_URL=redis://localhost:6379
CLIENT_URL=http://localhost:3000
```

## API 文件

詳細 API 文件請參考 `/api-docs` 端點。

## 技術堆疊

### 前端
- Flutter 3.x
- Provider / BLoC 狀態管理
- Dio HTTP 客戶端
- Firebase (Auth, Cloud Messaging, Firestore)

### 後端
- Node.js + Express.js
- TypeScript
- MongoDB + PostgreSQL
- Redis 快取
- Socket.IO WebSocket

## 授權

MIT License
