# 第一次 Flask - HTTP 應用訪問

## 專案目標

創建一個簡單的 Flask HTTP 應用，當用戶訪問 `localhost:8080/about-me` 時，顯示「證偉會影分身的文字」。

## 實作計畫

### 1. 環境準備

#### 1.1 啟動虛擬環境
```powershell
.\venv\Scripts\Activate.ps1
```

#### 1.2 安裝 Flask 套件
```bash
pip install flask
```

#### 1.3 更新 requirements.txt
```bash
pip freeze > requirements.txt
```

**預期新增的套件：**
- `Flask` (主套件)
- `Werkzeug` (Flask 依賴)
- `Jinja2` (模板引擎)
- `click` (命令行工具)
- 其他 Flask 相依套件

---

### 2. 建立 Flask 應用

#### 2.1 創建主應用檔案
**檔案名稱：** `app.py`

**預期內容：**
```python
from flask import Flask

app = Flask(__name__)

@app.route('/about-me')
def about_me():
    return "證偉會影分身的文字"

if __name__ == '__main__':
    app.run(host='0.0.0.0', port=8080, debug=True)
```

**程式碼說明：**
- 匯入 Flask 模組
- 建立 Flask 應用實例
- 使用 `@app.route()` 裝飾器定義路由 `/about-me`
- `about_me()` 函數返回指定文字
- 設定應用運行在 `0.0.0.0:8080`（允許 localhost 訪問）
- `debug=True` 啟用除錯模式（開發時方便）

---

### 3. 專案結構

完成後的專案結構：
```
network_engineer_demo/
├── venv/                # 虛擬環境
├── app.py              # Flask 主應用程式 [新增]
├── requirements.txt    # 更新後的套件清單
├── .gitignore         
└── README.md          
```

---

### 4. 執行與測試

#### 4.1 啟動應用
```bash
python app.py
```

**預期輸出：**
```
 * Serving Flask app 'app'
 * Debug mode: on
WARNING: This is a development server. Do not use it in a production deployment.
 * Running on http://0.0.0.0:8080
```

#### 4.2 測試方式

**方法一：瀏覽器測試**
- 開啟瀏覽器
- 訪問：`http://localhost:8080/about-me`
- 預期看到：`證偽會影分身的文字`

**方法二：curl 測試**
```bash
curl http://localhost:8080/about-me
```

**方法三：PowerShell 測試**
```powershell
Invoke-WebRequest -Uri http://localhost:8080/about-me
```

---

### 5. 可選增強功能（討論後決定是否實作）

#### 5.1 添加更多路由
```python
@app.route('/')
def index():
    return "歡迎來到證偉的 Flask 應用！"
```

#### 5.2 使用 HTML 模板
- 創建 `templates/` 目錄
- 使用 Jinja2 模板引擎
- 返回格式化的 HTML 頁面

#### 5.3 添加 CSS 樣式
- 創建 `static/` 目錄
- 添加 CSS 檔案美化頁面

#### 5.4 錯誤處理
```python
@app.errorhandler(404)
def page_not_found(e):
    return "頁面找不到！", 404
```

---

## 預估時間

- **環境準備：** 2-3 分鐘
- **創建應用：** 1-2 分鐘  
- **測試驗證：** 1-2 分鐘
- **總計：** 約 5-7 分鐘

---

## 需要討論的問題

1. **除了 `/about-me` 路由，是否需要添加首頁路由 `/`？**

2. **要用純文字返回，還是返回 HTML 頁面？**
   - 純文字：直接返回字串（最簡單）
   - HTML：可以添加格式、樣式（較美觀）

3. **是否需要添加其他路由或功能？**

4. **debug 模式設定：**
   - 開發時建議 `debug=True`（自動重載、顯示錯誤）
   - 正式環境應該 `debug=False`
   - 目前先用哪個？

5. **是否需要添加日誌記錄功能？**

---

## 注意事項

- ⚠️ Port 8080 需確保未被其他程式佔用
- ⚠️ 使用 `Ctrl+C` 可以停止 Flask 應用
- ⚠️ `debug=True` 僅供開發使用，不可用於正式環境
- ✅ 虛擬環境必須處於啟動狀態才能運行應用
