## 系统运行及配置说明

### 一、系统模块划分

#### 1. 前端模块
- **位置**：`templates/`（HTML模板）、`static/`（静态资源：JS、CSS、图片等）
- **功能**：负责用户界面展示，包括岗位数据可视化、词云、图表、薪资推测、岗位匹配、用户登录注册等。
- **主要页面**：
  - `index.html`：首页
  - `job-speculate.html`、`salary-speculate.html`：岗位/薪资推测
  - `charts.html`、`tables.html`：数据图表与表格
  - 其他岗位相关页面如 `java.html`、`python.html` 等

#### 2. 爬虫模块
- **位置**：`sprider/`
- **核心文件**：`job_description.py`
- **功能**：通过 DrissionPage、requests 等库，自动化抓取 Boss 直聘等平台的岗位数据，支持城市、职位等多维度采集，数据保存为本地文件或数据库。
- **配置**：`custom_config.json`、`city_id.json`、`job_name.json` 用于城市、职位等参数配置。

#### 3. 后端模块
- **位置**：`app.py`（主入口）、`app/`、`extensions.py`、`models.py`、`mysql.py` 等
- **功能**：
  - 提供基于 Flask 的 Web 服务，路由管理、用户认证、权限控制
  - 数据库操作（MySQL），数据的增删查改
  - API接口，供前端页面调用
  - 日志、缓存、限流等中间件支持

#### 4. 处理模块
- **位置**：`cloud.py`、`app/utils/`、`app/scripts/`
- **功能**：
  - 数据清洗、统计、分析
  - 词云、图表等可视化数据生成
  - 工具类、脚本类（如 `analyze_jobs.py`、`train_classifier.py`）用于数据分析、模型训练等

#### 5. 算法模块
- **位置**：`model/`、`speculate.py`、`match.py`
- **功能**：
  - 薪资预测、岗位匹配等核心算法
  - 支持多种机器学习模型（如线性回归、XGBoost、LightGBM、CatBoost等）
  - `speculate.py` 负责薪资推测，`match.py` 负责岗位匹配，`model/model_experiment.py` 提供算法实验模板

---

### 二、运行环境与依赖

#### 1. Python 版本
建议使用 Python 3.8 及以上版本。

#### 2. 依赖库安装
项目依赖已在 `requirements.txt` 中列出，主要包括：
- Flask 及相关扩展
- pandas、numpy、scikit-learn、xgboost、lightgbm、joblib
- 其他：pymysql、wordcloud、matplotlib、DrissionPage 等

**安装方法**：
```bash
pip install -r requirements.txt
```

#### 3. 数据库配置
- 需安装 MySQL 数据库，推荐 5.7 及以上版本。
- 创建数据库 `spiderdatabase`，并导入 `spiderdatabase.sql`（如有）。
- 修改 `app.py`、`speculate.py` 等文件中的数据库连接参数（如用户名、密码、端口等）以匹配本地环境。

#### 4. 其他环境要求
- Windows 系统需保证字体路径 `C:\Windows\Fonts\msyh.ttc` 存在（用于词云生成）。
- 若需使用爬虫，需安装 Chrome 浏览器及 DrissionPage 相关依赖。

---

### 三、系统运行方法

#### 1. 启动后端服务
在项目根目录下运行：
```bash
python app.py
```
启动后访问 `http://127.0.0.1:5000` 即可进入系统首页。

#### 2. 运行爬虫采集数据
- 修改 `sprider/custom_config.json`、`city_id.json`、`job_name.json` 配置采集参数。
- 运行爬虫主程序（如 `sprider/job_description.py`），采集数据将自动保存到本地或数据库。

#### 3. 数据处理与模型训练
- 可根据需要运行 `app/scripts/` 下的脚本进行数据分析、模型训练等。
- 算法实验可参考 `model/model_experiment.py`。

#### 4. 用户操作说明
- **注册/登录**：用户可在首页注册新账号或登录已有账号。
- **岗位浏览与查询**：登录后可浏览各类岗位信息、查看数据图表、词云等。
- **薪资推测/岗位匹配**：在对应页面输入相关信息，系统自动推测薪资或推荐岗位。
- **数据更新**：如需采集新数据，修改爬虫关键词配置并重新运行爬虫。

---

### 四、常见问题与特殊配置

1. **数据库连接失败**：请检查 MySQL 是否启动，用户名、密码、端口、数据库名是否正确。
2. **依赖安装失败**：建议使用国内镜像源或升级 pip 后重试。
3. **词云中文乱码**：请确保 `msyh.ttc` 字体文件存在，或修改 `cloud.py` 中的 `font_path` 路径为本地可用的中文字体。
4. **爬虫无法登录**：Boss 直聘需扫码登录，运行爬虫时请根据提示扫码。
5. **端口冲突**：如 5000 端口被占用，可在 `app.py` 中修改 Flask 启动端口。

---

### 五、目录结构简述

- `app.py`：系统主入口
- `templates/`：前端页面模板
- `static/`：前端静态资源
- `sprider/`：爬虫模块
- `model/`：算法与模型
- `cloud.py`、`speculate.py`、`match.py`：数据处理与算法实现
- `app/`、`extensions.py`、`models.py`：后端业务与数据库
- `requirements.txt`：依赖列表
- `README.md`：简要说明

---

如需进一步定制说明文档或补充详细操作步骤，请告知具体需求！
