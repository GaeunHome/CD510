# CD510 - 伍壹零唱片行

[![Java](https://img.shields.io/badge/Java-JSP-ED8B00)](https://www.oracle.com/java/)
[![MySQL](https://img.shields.io/badge/MySQL-8.0-4479A1)](https://www.mysql.com/)
[![Tomcat](https://img.shields.io/badge/Tomcat-10.0-F8DC75)](https://tomcat.apache.org/)

一個以販售專輯為主題的電商購物網站，具備會員系統、商品瀏覽、購物車、訂單記錄與後台管理功能。

## 團隊成員

| 角色 | 成員 |
|------|------|
| **前端設計** | 張睿哲、黃品翰 |
| **後端開發** | 侯文家、吳彥霖 |

## 技術堆疊

| 類別 | 技術 |
|------|------|
| **前端** | HTML, CSS, JavaScript |
| **後端** | JSP (Java Server Pages) |
| **資料庫** | MySQL 8.0 |
| **伺服器** | Apache Tomcat 10.0 |

## 專案目標

建立學生對於前端與後端的分工概念並實踐，同時讓專案人員熟悉上述核心技術。

## 核心功能

### 登入、註冊、登出

1. 顧客可通過導覽列查看目前的登入狀況，若尚未登入則引導至登入介面，已登入則建立 session，顧客按下登出後移除 session。
2. 顧客可在網站上註冊帳號與密碼，並填寫個人資料。
3. 註冊時若帳號重複，頁面會直接顯示「帳號重複，3秒後回註冊頁」的文字（不是彈出視窗），3 秒後自動回到註冊頁重新填寫。
4. 登入時若帳號或密碼錯誤，會彈出「登入失敗 ! 帳號或密碼不符 !」的提示視窗並回到登入頁；不會分開提示是帳號錯誤還是密碼錯誤。
5. 登入時若帳號或密碼沒有填寫，會彈出提示視窗並回到登入頁。
6. 所有帶入變數的 SQL（表單參數、session，以及從資料庫讀出再拿來查詢的值）都用 PreparedStatement 綁定參數，避免 SQL Injection；只有不含任何變數的固定 SQL（例如 `USE album`、`SELECT * FROM product`）直接執行。

### 商品頁面展示

1. 所有商品資料已儲存至資料庫，並由 `product.jsp` 模板展示。
2. 顧客可通過選擇相應的選購按鈕進入商品頁面，並查看商品詳情。
3. 商品頁面有評論區功能，顧客可留下評論並送出，評論會即時顯示在該商品頁面。

### 購物車

1. 只有會員可進入該頁面，未登入的顧客將看到提示視窗並被引導至登入介面。
2. 會員可選擇商品並指定數量，這些商品將顯示於購物車頁面。
3. 會員可在購物車頁面移除商品，調整選購內容。
4. 即使重新登入，只要未結帳或未移除商品，會員仍可在購物車中查看先前選購的商品。

### 庫存管理

1. 顧客結帳後，資料庫內的專輯數量會根據顧客的購買數量自動減少，實現庫存管理功能。

### 搜尋

1. 顧客可通過搜尋欄輸入關鍵字找到目標商品，便捷的商品搜尋功能提升了使用體驗。

### 會員資料修改

1. 只有會員可進入該頁面，未登入的顧客會被引導至登入介面。
2. 會員可修改帳號以外的資料：密碼、姓名、電話、Email 與性別（會員資料沒有地址欄位）。

### 訂單記錄

1. 只有會員可進入該頁面，未登入的顧客會被引導至登入介面。
2. 會員可查看自己過去的訂單記錄，包括購買時間、商品名稱、數量等詳細資料。

### 後台管理

1. 以管理員帳號（`vip` 資料表中 `vip_id` 為 1 的帳號）登入後，會自動導向後台。
2. 管理員可使用管理員帳號與密碼登入後台介面，並透過後台功能：
   - 新增商品
   - 刪除商品
   - 瀏覽訂單記錄
   - 回饋表單資訊
3. 後台提供便捷的商品與訂單管理功能，幫助管理員維護網站運營。

## 技術架構

- **前端**：使用 HTML, CSS, JavaScript 進行網頁設計，確保響應式設計和良好的使用者體驗。
- **後端**：使用 JSP 技術來實現動態頁面渲染，與 MySQL 資料庫進行資料交互，並使用 Tomcat 10.0 作為應用伺服器來部署和執行網站。
- **資料庫**：使用 MySQL 來儲存商品資料、顧客資訊、訂單記錄等，並確保數據一致性與安全性。

## 系統設計

### 頁面組織

網站內容都在 `src/`，依功能分成五個資料夾，入口 `src/index.jsp` 會導向首頁 `pages/index.jsp`：

| 資料夾 | 用途 |
|--------|------|
| `pages/` | 前台瀏覽：首頁、各語系專輯列表、商品詳情、搜尋、關於我們 |
| `auth/` | 會員：登入、註冊、登出、會員資料修改 |
| `cart/` | 購物車、結帳與訂單記錄 |
| `admin/` | 後台：訂單管理、商品新增／修改／刪除 |
| `misc/` | 商品評論、回饋表單、退貨 |

各頁面之間以相對路徑（如 `../auth/login.jsp`、`../assets/css/index.css`）互相連結；資料庫存放的圖片路徑（如 `assets/images/...`）由頁面加上 `../` 輸出。

### 運作流程

- **動態頁面**：每個 JSP 以 JDBC 連線 MySQL 的 `album` 資料庫，查詢結果直接組成 HTML 輸出。
- **登入狀態**：登入成功後把會員資訊存入 session；各頁面 include `auth/issignin.jsp`，依 session 在導覽列顯示「登入／註冊」或「登出」。購物車、訂單記錄、會員資料等頁面會先檢查 session，未登入時以提示視窗導向登入頁。
- **商品頁模板**：所有商品共用 `pages/product.jsp`，以參數 `gopro` 帶入商品編號，從資料庫讀出商品資訊與評論。
- **首頁內容**：輪播圖與廣告由 `slideshow`、`ad` 資料表讀取，並以 `counter` 記錄瀏覽人次。
- **結帳與庫存**：結帳時把購物車商品寫入訂單，並依購買數量扣除 `product` 的庫存。

### 主要資料表

| 資料表 | 內容 |
|--------|------|
| `vip` | 會員帳號、密碼與個人資料 |
| `product` | 專輯商品（名稱、歌手、價格、庫存、圖片路徑等） |
| `car` | 購物車 |
| `orders` | 訂單記錄 |
| `message` | 商品評論 |
| `response` | 回饋表單 |
| `returns` | 退貨記錄 |
| `slideshow`、`ad`、`counter` | 首頁輪播、廣告與瀏覽人次 |
| `member` | 「關於我們」頁的團隊成員介紹 |
| `manage` | 管理員帳號與密碼。資料表有建立，但程式沒有用到；後台登入是看 `vip` 的 `vip_id` 是否為 1 |

## 可加強部分

對於資料庫管理較不熟悉，未來將加強資料庫正規化之觀念。

## 專案結構

```
CD510/
├── src/                            # 網站根目錄（部署到 Tomcat 的內容）
│   ├── index.jsp                   # 入口，導向 pages/index.jsp
│   ├── config.jsp                  # 資料庫連線設定（auth/ 部分頁面引用）
│   │
│   ├── pages/                      # 前台頁面
│   │   ├── index.jsp               # 首頁
│   │   ├── chinese.jsp             # 華語專輯頁
│   │   ├── korea.jsp               # 韓語專輯頁
│   │   ├── japan.jsp               # 日語專輯頁
│   │   ├── english.jsp             # 英語專輯頁
│   │   ├── product.jsp             # 商品詳情頁
│   │   ├── search.jsp              # 搜尋功能
│   │   └── aboutus.jsp             # 關於我們
│   │
│   ├── auth/                       # 會員認證
│   │   ├── login.jsp               # 登入頁面
│   │   ├── signup.jsp              # 註冊頁面
│   │   ├── logout.jsp              # 登出
│   │   ├── check.jsp               # 登入驗證
│   │   ├── issignin.jsp            # 登入狀態檢查（被各頁面 include）
│   │   ├── setup.jsp               # 會員設定
│   │   ├── updatemember.jsp        # 更新會員資料
│   │   └── addvip.jsp              # 註冊處理
│   │
│   ├── cart/                       # 購物車與訂單
│   │   ├── car.jsp                 # 購物車頁面
│   │   ├── addtocar.jsp            # 加入購物車
│   │   ├── shopcar_drop.jsp        # 移除購物車商品
│   │   ├── buy.jsp                 # 結帳處理
│   │   └── order.jsp               # 訂單記錄
│   │
│   ├── admin/                      # 後台管理
│   │   ├── back_manage.jsp         # 管理主頁（訂單管理）
│   │   ├── back_new.jsp            # 新增商品頁
│   │   ├── back_reset.jsp          # 修改商品頁
│   │   ├── back_delete.jsp         # 刪除商品頁
│   │   ├── addproduct.jsp          # 新增商品處理
│   │   ├── alterproduct.jsp        # 修改商品處理
│   │   ├── deleteproduct.jsp       # 刪除商品處理
│   │   └── resetproduct.jsp        # 修改商品表單
│   │
│   ├── misc/                       # 其他功能
│   │   ├── add.jsp                 # 新增商品評論
│   │   ├── add2.jsp                # 新增回饋意見
│   │   ├── response.jsp            # 回饋表單意見（後台）
│   │   └── return.jsp              # 退貨處理
│   │
│   └── assets/
│       ├── css/                    # 樣式表
│       ├── js/                     # JavaScript
│       └── images/                 # 商品圖片與素材
│
├── database/
│   ├── album.sql                   # 網站使用的資料庫（結構與資料）
│   └── store.sql                   # 早期版本的資料庫
│
├── .gitignore
└── README.md
```


## 快速開始

### 系統需求

| 項目 | 需求 |
|------|------|
| **JDK** | 8+ |
| **MySQL** | 8.0 |
| **Tomcat** | 10.0 |
| **JDBC 驅動** | MySQL Connector/J 8.x |

### 安裝步驟

1. 匯入資料庫（網站只使用 `album`）

```bash
mysql -u root -p < database/album.sql
```

2. 把 MySQL Connector/J 的 jar 檔放到 Tomcat 的 `lib/` 目錄。

3. 網站以帳號 `root`、密碼 `1234` 連線本機 MySQL（各 JSP 的 `getConnection(url,"root","1234")` 與 `src/config.jsp`），請讓本機 MySQL 使用相同帳密，或自行修改這些設定。

4. 將 `src/` 部署為 Tomcat 的 `CD510` 應用程式

```bash
cp -R src "$CATALINA_HOME/webapps/CD510"
```

5. 啟動 Tomcat，瀏覽 `http://localhost:8080/CD510/`（會自動導向 `pages/index.jsp`）。

6. 後台：以 `vip_id` 為 1 的帳號登入（帳號密碼見 `database/album.sql` 的 `vip` 資料）。
