# KOISHI 部署指南

本文说明如何在本地或服务器上部署 **招聘大数据分析平台**（源码目录：`01-程序源码`）。默认服务端口为 **8080**。

---

## 1. 环境要求

| 项目 | 建议 |
|------|------|
| 操作系统 | Windows 10/11（已验证）；Linux / macOS 也可，需改字体路径 |
| Python | 3.8 及以上 |
| MySQL | 5.7 / 8.0+ |
| 浏览器 | Chrome（爬虫可选依赖） |
| 磁盘 | 建议预留足够空间存放岗位数据与模型文件 |

可选：

- Chrome + [DrissionPage](https://github.com/g1879/DrissionPage)：运行 `sprider/` 爬虫时需要
- 中文字体：Windows 词云默认使用 `C:\Windows\Fonts\msyh.ttc`（微软雅黑）

---

## 2. 获取代码

```bash
# 若已克隆本仓库，进入源码目录即可
cd 01-程序源码
```

建议使用虚拟环境：

```bash
python -m venv .venv

# Windows PowerShell
.\.venv\Scripts\Activate.ps1

# Windows CMD
.\.venv\Scripts\activate.bat

# Linux / macOS
source .venv/bin/activate
```

---

## 3. 安装 Python 依赖

```bash
pip install -r requirements.txt -i https://pypi.tuna.tsinghua.edu.cn/simple
```

`requirements.txt` 主要包含 Flask 生态、pandas / numpy、scikit-learn、xgboost、lightgbm、pymysql、jieba 等。

若安装 xgboost / lightgbm 失败，可先升级 pip 与编译工具，或按官方文档安装预编译轮子。

爬虫额外依赖（按需）：

```bash
pip install DrissionPage requests
```

---

## 4. 准备数据库

### 4.1 启动 MySQL

确保本机 MySQL 服务已启动，并可用账号登录。

### 4.2 创建库并导入脚本

仓库提供多份 SQL，可按实际情况选择：

| 文件 | 位置 |
|------|------|
| `06-数据库脚本文件.sql` | 仓库根目录 |
| `spiderdatabase.sql` 等 | `01-程序源码/sql/` |

示例（按你的 MySQL 账号调整）：

```bash
mysql -u root -p < ../06-数据库脚本文件.sql
```

或在客户端中手动执行脚本内容。

> **注意：** 源码 `app.py` 中默认连接库名为 `recruitment`：
>
> ```text
> mysql+pymysql://root:123456@localhost:3306/recruitment
> ```
>
> 若脚本创建的是其他库名（如 `spiderdatabase`），请二选一：
>
> 1. 把库改名为 `recruitment`，或  
> 2. 修改 `app.py`（以及 `speculate.py` 等）中的连接串，与真实库名、账号、密码一致。

### 4.3 修改数据库配置

编辑 `01-程序源码/app.py`：

```python
app.config['SQLALCHEMY_DATABASE_URI'] = 'mysql+pymysql://用户名:密码@主机:3306/数据库名'
app.config['SECRET_KEY'] = '请换成随机长字符串'
```

同步检查：

- `speculate.py`
- `mysql.py` / `mysql1.py`
- 其他硬编码了账号密码的脚本

生产环境请勿使用代码中的默认口令。

---

## 5. 启动 Web 服务

### 方式 A：命令行（推荐）

```bash
cd 01-程序源码
python app.py
```

控制台无报错后，浏览器访问：

```text
http://127.0.0.1:8080
```

`app.py` 末尾默认：

```python
app.run(host='0.0.0.0', port=8080)
```

- `0.0.0.0`：允许局域网其他设备访问（注意防火墙）
- 改端口：修改 `port=` 参数，并同步修改 `run.bat` 中的 URL

### 方式 B：Windows 一键脚本

双击或执行 `01-程序源码/run.bat`：会启动 `python app.py` 并打开浏览器。

### 方式 C：打包为 exe

详见 [`01-程序源码/打包.md`](./01-程序源码/打包.md)。概要：

```bash
pip install pyinstaller
pyinstaller -F app.py --add-data "templates;templates" --add-data "static;static"
```

将生成的 `dist/app.exe` 与 `static/`、`templates/`、配置文件放在同一目录；MySQL 仍需单独安装。

---

## 6. 首次使用

1. 打开 `http://127.0.0.1:8080`，进入登录 / 注册页  
2. 注册账号并登录  
3. 在侧边栏进入各技术栈看板、图表、薪资推测、岗位匹配等功能  

若页面空白或接口报错，优先检查：

- MySQL 是否通、库表是否导入完整  
- `logs/app.log` 中的异常信息  

---

## 7. 爬虫（可选）

用于采集 / 更新岗位数据：

1. 编辑 `sprider/custom_config.json`、`city_id.json`、`job_name.json`  
2. 安装 Chrome，并安装 DrissionPage 等依赖  
3. 运行爬虫入口（如 `sprider/job_description.py`）  
4. 按提示完成可能需要的扫码登录  

采集结果会写入本地文件或数据库，具体以脚本实现为准。再次分析前请确认数据已入库且字段与系统查询一致。

---

## 8. 数据处理与模型（可选）

- `app/scripts/`：分析、分类器训练等脚本  
- `model/model_experiment.py`：算法实验模板  
- `cloud.py`：词云生成（注意字体路径）  

Linux / macOS 需将词云 `font_path` 改为本机中文字体，例如：

```text
/usr/share/fonts/truetype/wqy/wqy-microhei.ttc
```

---

## 9. 服务器部署建议

开发模式的 `app.run()` 仅适合本机试用。对外服务建议：

1. 使用 **gunicorn** / **waitress** + Nginx 反向代理  
2. 关闭 `debug=True`，配置强随机 `SECRET_KEY`  
3. 数据库使用独立账号，最小权限，禁止 root 远程明文弱口令  
4. 限流已集成 Flask-Limiter，可按需调整存储后端（如 Redis）  
5. 日志目录 `logs/` 保持可写，并纳入日志轮转  

示例（Linux，需先 `pip install gunicorn`）：

```bash
cd 01-程序源码
gunicorn -w 2 -b 0.0.0.0:8080 "app:app"
```

（若应用工厂结构不同，请按实际入口调整。）

---

## 10. 常见问题

| 现象 | 处理 |
|------|------|
| 无法连接数据库 | 检查 MySQL 服务、端口、库名、用户名密码是否与 URI 一致 |
| 依赖安装失败 | 换国内镜像；单独安装失败包的预编译版本 |
| 5000 打不开 | 本项目默认端口是 **8080**，不是 5000 |
| 词云中文乱码 | 确认雅黑字体存在，或修改 `cloud.py` 字体路径 |
| 端口占用 | 修改 `app.run(..., port=xxxx)` |
| 爬虫登录失败 | Boss 直聘等站点可能需扫码；核对浏览器与 DrissionPage 版本 |
| 页面样式丢失 | 确认 `static/` 路径完整，不要只复制 `app.py` |

---

## 11. 配置检查清单

部署前快速确认：

- [ ] Python 虚拟环境已激活，`requirements.txt` 已安装  
- [ ] MySQL 已导入，且 URI 与真实库一致  
- [ ] `SECRET_KEY` 已更换  
- [ ] `python app.py` 可启动，无 Traceback  
- [ ] 浏览器能打开登录页，注册后可进入首页  
- [ ] （可选）截图功能与 [`07-系统运行截图`](./07-系统运行截图/) 中一致  

更多模块说明见 [`01-程序源码/README.md`](./01-程序源码/README.md)。
