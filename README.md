# KOISHI — 招聘大数据分析平台

基于 Boss 直聘等招聘站点公开岗位数据，完成采集、清洗、可视化与智能分析的开源系统。覆盖岗位行情看板、薪资推测、岗位匹配与多技术栈人才市场洞察。

[项目主页](./docs/index.html) · [部署指南](./DEPLOY.md) · License: [Apache-2.0](./01-程序源码/LICENSE)

---

## 项目简介

KOISHI（品牌展示名）是一套以 Flask 为核心的招聘数据中台，面向需要理解本地求职市场、做薪资参考或岗位匹配的个人、学生与研究场景。系统将爬虫采集、MySQL 存储、统计分析、机器学习预测与 Web 可视化串成完整链路。

**你可以用它做什么：**

- 浏览 Java / Python / 前端 / 移动端等热门方向的岗位结构、学历与经验分布
- 根据城市、经验、学历等输入，获得薪资区间参考（多模型支持）
- 按技能与意向匹配推荐相关岗位
- 通过图表、雷达图与词云观察技能与福利关键词趋势
- 按需扩展爬虫，持续更新本地人才市场样本

---

## 功能一览

| 模块 | 说明 |
|------|------|
| 用户体系 | 注册 / 登录 / 权限控制 |
| 岗位看板 | 多技术栈岗位页、图表与表格分析 |
| 薪资推测 | `speculate.py` + 回归类模型（含 XGBoost / LightGBM 等） |
| 岗位匹配 | `match.py` 基于技能与岗位描述的推荐 |
| 数据可视化 | ECharts 图表、词云等 |
| 数据采集 | `sprider/` 基于 DrissionPage / requests 的岗位采集 |
| 管理能力 | 日志、缓存、接口限流等中间件 |

---

## 技术栈

- **后端**：Python 3.8+、Flask、Flask-Login、Flask-SQLAlchemy、Flask-Limiter、Flask-Caching
- **数据**：MySQL、pandas、jieba
- **算法**：scikit-learn、XGBoost、LightGBM、joblib
- **前端**：Jinja2 模板、SB Admin 2、ECharts、Font Awesome
- **爬虫**：DrissionPage、requests（可选）

---

## 仓库结构

```text
boss/
├── README.md                 # 本文件（开源介绍）
├── DEPLOY.md                 # 部署与运行说明
├── docs/                     # 项目主页（静态介绍页）
├── 01-程序源码/               # 可运行源码目录
│   ├── app.py                # Flask 主入口（默认 8080）
│   ├── speculate.py          # 薪资推测
│   ├── match.py              # 岗位匹配
│   ├── cloud.py              # 词云等处理
│   ├── sprider/              # 爬虫
│   ├── model/                # 模型与实验
│   ├── templates/ · static/  # 前端
│   ├── sql/                  # SQL 脚本
│   └── requirements.txt
├── 06-数据库脚本文件.sql
├── 07-系统运行截图/
└── …
```

---

## 快速开始

完整步骤见 [DEPLOY.md](./DEPLOY.md)。最短路径：

```bash
# 1. 进入源码目录
cd 01-程序源码

# 2. 安装依赖
pip install -r requirements.txt

# 3. 准备 MySQL，导入 SQL，并将 app.py 中数据库连接改为本机配置
#    默认示例：mysql+pymysql://root:123456@localhost:3306/recruitment

# 4. 启动
python app.py
# 或双击 run.bat（Windows）

# 5. 浏览器访问
http://127.0.0.1:8080
```

---

## 界面预览

| 登录 | 岗位分析 | 薪资预测 |
|:---:|:---:|:---:|
| ![登录](./docs/assets/0701-登录页面.png) | ![Java 分析](./docs/assets/0707-java岗位分析页面.png) | ![薪资预测](./docs/assets/0705-薪资预测页面.png) |

更多截图见 [`07-系统运行截图/`](./07-系统运行截图/) 与 [项目主页](./docs/index.html)。

---

## 未纳入仓库的大文件

受 GitHub 单文件 **100MB** 限制，以下内容已写入 `.gitignore`，需本地保留或自行用网盘 / Release 附件分发：

| 文件 | 约大小 |
|------|--------|
| `03-系统演示视频.mp4` | 149 MB |
| `06-数据库脚本文件.sql` | 110 MB |
| `01-程序源码/sql/spiderdatabase.sql` | 110 MB |
| `01-程序源码/model/salary/data/processed_data.csv` | 164 MB |
| `01-程序源码/demo/`、`01-程序源码/build/` | 虚拟环境与打包产物 |

可继续使用仓库内较小的 `01-程序源码/sql/cleanse.sql`、`insert_jobs.sql` 作为参考；完整库请在本地导入未上传的 SQL。

---

## 开源协议

本项目采用 [Apache License 2.0](./01-程序源码/LICENSE) 开源。

你可自由使用、修改与分发，但需保留版权与许可证声明；若以该软件为基础发布作品，请遵守 Apache-2.0 的 NOTICE / 归属要求。

**合规提示：** 对第三方招聘网站进行数据采集时，请自行遵守目标站服务条款、robots 规则与当地法律法规；本仓库爬虫仅供学习研究参考。

---

## 贡献

欢迎提交 Issue 与 Pull Request：修复缺陷、完善文档、优化模型与部署方式均可。建议先描述目标与复现环境，再附上改动说明。

---

## 相关文档

| 文档 | 内容 |
|------|------|
| [DEPLOY.md](./DEPLOY.md) | 环境、数据库、启动、爬虫、打包、排障 |
| [01-程序源码/README.md](./01-程序源码/README.md) | 模块划分与配置说明 |
| [01-程序源码/打包.md](./01-程序源码/打包.md) | PyInstaller 打包成 exe |
| [docs/index.html](./docs/index.html) | 可视化项目主页 |
