# Python 專案環境設置

## 虛擬環境已設置完成

此專案使用 Python venv 進行套件管理。

## 如何使用

### 啟動虛擬環境

在 Windows PowerShell 中：
```powershell
.\venv\Scripts\Activate.ps1
```

或在 Windows CMD 中：
```cmd
.\venv\Scripts\activate.bat
```

### 安裝套件

啟動虛擬環境後，使用 pip 安裝所需套件：
```bash
pip install <套件名稱>
```

### 產生 requirements.txt

安裝完所需套件後，可以產生套件清單：
```bash
pip freeze > requirements.txt
```

### 從 requirements.txt 安裝套件

若要在其他環境中安裝相同套件：
```bash
pip install -r requirements.txt
```

### 退出虛擬環境

```bash
deactivate
```

## 專案結構

```
network_engineer_demo/
├── venv/              # 虛擬環境目錄
├── README.md          # 此說明文件
└── (你的專案檔案)
```
