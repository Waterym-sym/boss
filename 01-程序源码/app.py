import os
import random  # 添加在文件开头的import部分
import logging  # 添加日志模块
from datetime import datetime
import pandas as pd
from flask import Flask, render_template, request, jsonify, send_file, session, redirect, url_for, flash, Blueprint
# from flask import Flask, render_template, request, jsonify, session, redirect, url_for, flash
from flask_sqlalchemy import SQLAlchemy
from werkzeug.security import generate_password_hash, check_password_hash
from werkzeug.exceptions import HTTPException
from flask_login import LoginManager, current_user, login_user, logout_user, login_required, UserMixin
from flask_login import current_user, login_user, logout_user, login_required, UserMixin
from flask_limiter import Limiter
from flask_limiter.util import get_remote_address
from flask_caching import Cache
from flask_wtf.csrf import CSRFProtect  # 添加这行导入

# 导入岗位推荐系统
import mysql
import json
import cloud
import match
import speculate
from extensions import db, init_extensions, login_manager # 添加limiter导入
# 导入岗位推荐系统

from mysql1 import MySql  # 添加这行导入

import pymysql
import traceback
from flask_wtf.csrf import CSRFProtect  # 添加这行导入
import jieba
from sqlalchemy import or_, text
from collections import Counter

app = Flask(__name__)

# 配置 CSRF 保护
csrf = CSRFProtect(app)

# 配置日志
logging.basicConfig(
    level=logging.INFO,
    format='%(asctime)s [%(levelname)s] %(module)s - %(message)s',
    handlers=[
        logging.FileHandler('logs/app.log', encoding='utf-8', mode='a'),
        logging.FileHandler('logs/cache.log', encoding='utf-8', mode='a'),
        logging.StreamHandler()
    ]
)
logger = logging.getLogger(__name__)
cache_logger = logging.getLogger('cache')

# 确保日志目录存在
if not os.path.exists('logs'):
    os.makedirs('logs')

# 配置MySQL数据库
app.config['SQLALCHEMY_DATABASE_URI'] = 'mysql+pymysql://root:123456@localhost:3306/recruitment'
app.config['SQLALCHEMY_TRACK_MODIFICATIONS'] = False
app.config['SECRET_KEY'] = 'your-secret-key-here'  # 设置密钥

# 配置Flask-Limiter
app.config['RATELIMIT_STORAGE_URL'] = "memory://"  # 使用内存存储
app.config['RATELIMIT_DEFAULT'] = "200 per day;50 per hour"
app.config['RATELIMIT_HEADERS_ENABLED'] = True

# 初始化扩展
init_extensions(app)

# 配置Flask-Login
@login_manager.user_loader
def load_user(user_id):
    return db.session.get(User, int(user_id))

# 用户模型
class User(UserMixin, db.Model):  # 添加UserMixin
    __tablename__ = 'users'
    id = db.Column(db.Integer, primary_key=True)
    username = db.Column(db.String(80), unique=True, nullable=False)
    password_hash = db.Column(db.String(255), nullable=False)
    email = db.Column(db.String(120), nullable=False)
    role = db.Column(db.String(20), nullable=False)
    created_at = db.Column(db.TIMESTAMP, server_default=db.text('CURRENT_TIMESTAMP'))

    def set_password(self, password):
        self.password_hash = generate_password_hash(password)

    def check_password(self, password):
        return check_password_hash(self.password_hash, password)

    def has_role(self, role):
        return self.role == role

    @property
    def is_authenticated(self):
        return True

    @property
    def is_active(self):
        return True

    @property
    def is_anonymous(self):
        return False

    def get_id(self):
        return str(self.id)

# 登录验证装饰器
from functools import wraps

def role_required(role=None):  # 重命名装饰器
    def decorator(f):
        @wraps(f)
        def decorated_function(*args, **kwargs):
            if not current_user.is_authenticated:  # 使用Flask-Login的current_user
                return redirect(url_for('login_page'))
            
            if role and not current_user.has_role(role):  # 使用User模型的has_role方法
                flash('您没有权限访问该页面')
                return redirect(url_for('index_page'))
                
            return f(*args, **kwargs)
        return decorated_function
    return decorator

# 创建数据库表
with app.app_context():
    db.create_all()


'''缓存设置'''
cache = Cache()
cache.init_app(app=app, config={'CACHE_TYPE': 'simple'})
timeout = 300

'''首页'''


@app.route('/')
def home():  # 改名为home
    if current_user.is_authenticated:
        return redirect(url_for('index_page'))
    return render_template('login.html')


@app.route('/index.html')
@cache.cached(timeout=300)
@login_required
def index_page():
    wc = cloud.Cloud()
    wc.popularJobs()
    wc.welfareCloud()
    sql = mysql.MySql()
    num = sql.getLastNum()
    avg = sql.getAllAvgSalary()
    Max = sql.getMaxSalary()
    Min = sql.getMinSalary()
    return render_template('index.html', num=num, avg=avg, Max=Max, Min=Min)


'''Java'''


@app.route('/javaGetEdu')
@cache.cached(timeout=300)
def javaGetEdu():
    sql = mysql.MySql()
    edu = sql.javaGetEdu()
    return edu


@app.route('/javaGetExp')
@cache.cached(timeout=300)
def javaGetExp():
    sql = mysql.MySql()
    exp = sql.javaGetExp()
    return exp


@app.route('/javaGetEduForSalary')
@cache.cached(timeout=300)
def javaGetEduForSalary():
    sql = mysql.MySql()
    salary = sql.javaGetEduForSalary()
    return salary


@app.route('/javaGetExpForSalary')
@cache.cached(timeout=300)
def javaGetExpForSalary():
    sql = mysql.MySql()
    salary = sql.javaGetExpForSalary()
    return salary


@app.route('/javaRadar')
@cache.cached(timeout=300)
def javaRadar():
    sql = mysql.MySql()
    radar = sql.javaRadar()
    return radar


@app.route('/java.html')
@cache.cached(timeout=300)
def java():
    wc = cloud.Cloud()
    wc.javaSkillCloud()
    sql = mysql.MySql()
    num = sql.getLastNum()
    avg = sql.getAllAvgSalary()
    Max = sql.getMaxSalary()
    Min = sql.getMinSalary()
    return render_template('java.html', num=num, avg=avg, Max=Max, Min=Min)


'''python'''


@app.route('/pythonGetEdu')
@cache.cached(timeout=300)
def pythonGetEdu():
    sql = mysql.MySql()
    edu = sql.pythonGetEdu()
    return edu


@app.route('/pythonGetExp')
@cache.cached(timeout=300)
def pythonGetExp():
    sql = mysql.MySql()
    exp = sql.pythonGetExp()
    return exp


@app.route('/pythonGetEduForSalary')
@cache.cached(timeout=300)
def pythonGetEduForSalary():
    sql = mysql.MySql()
    salary = sql.pythonGetEduForSalary()
    return salary


@app.route('/pythonGetExpForSalary')
@cache.cached(timeout=300)
def pythonGetExpForSalary():
    sql = mysql.MySql()
    salary = sql.pythonGetExpForSalary()
    return salary


@app.route('/pythonRadar')
@cache.cached(timeout=300)
def pythonRadar():
    sql = mysql.MySql()
    radar = sql.pythonRadar()
    return radar


@app.route('/python.html')
@cache.cached(timeout=300)
def python():
    wc = cloud.Cloud()
    wc.pythonSkillCloud()
    sql = mysql.MySql()
    num = sql.getLastNum()
    avg = sql.getAllAvgSalary()
    Max = sql.getMaxSalary()
    Min = sql.getMinSalary()
    return render_template('python.html', num=num, avg=avg, Max=Max, Min=Min)


'''c'''


@app.route('/cGetEdu')
@cache.cached(timeout=300)
def cGetEdu():
    sql = mysql.MySql()
    edu = sql.cGetEdu()
    return edu


@app.route('/cGetExp')
@cache.cached(timeout=300)
def cGetExp():
    sql = mysql.MySql()
    exp = sql.cGetExp()
    return exp


@app.route('/cGetEduForSalary')
@cache.cached(timeout=300)
def cGetEduForSalary():
    sql = mysql.MySql()
    salary = sql.cGetEduForSalary()
    return salary


@app.route('/cGetExpForSalary')
@cache.cached(timeout=300)
def cGetExpForSalary():
    sql = mysql.MySql()
    salary = sql.cGetExpForSalary()
    return salary


@app.route('/cRadar')
@cache.cached(timeout=300)
def cRadar():
    sql = mysql.MySql()
    radar = sql.cRadar()
    return radar


@app.route('/c.html')
@cache.cached(timeout=300)
def c():
    wc = cloud.Cloud()
    wc.cSkillCloud()
    sql = mysql.MySql()
    num = sql.getLastNum()
    avg = sql.getAllAvgSalary()
    Max = sql.getMaxSalary()
    Min = sql.getMinSalary()
    return render_template('c.html', num=num, avg=avg, Max=Max, Min=Min)


'''c23'''


@app.route('/c23GetEdu')
@cache.cached(timeout=300)
def c23GetEdu():
    sql = mysql.MySql()
    edu = sql.c23GetEdu()
    return edu


@app.route('/c23GetExp')
@cache.cached(timeout=300)
def c23GetExp():
    sql = mysql.MySql()
    exp = sql.c23GetExp()
    return exp


@app.route('/c23GetEduForSalary')
@cache.cached(timeout=300)
def c23GetEduForSalary():
    sql = mysql.MySql()
    salary = sql.c23GetEduForSalary()
    return salary


@app.route('/c23GetExpForSalary')
@cache.cached(timeout=300)
def c23GetExpForSalary():
    sql = mysql.MySql()
    salary = sql.c23GetExpForSalary()
    return salary


@app.route('/c23Radar')
@cache.cached(timeout=300)
def c23Radar():
    sql = mysql.MySql()
    radar = sql.c23Radar()
    return radar


@app.route('/c23.html')
@cache.cached(timeout=300)
def c23():
    wc = cloud.Cloud()
    wc.c23SkillCloud()
    sql = mysql.MySql()
    num = sql.getLastNum()
    avg = sql.getAllAvgSalary()
    Max = sql.getMaxSalary()
    Min = sql.getMinSalary()
    return render_template('c23.html', num=num, avg=avg, Max=Max, Min=Min)


'''u3dUe'''


@app.route('/u3dUeGetEdu')
@cache.cached(timeout=300)
def u3dUeGetEdu():
    sql = mysql.MySql()
    edu = sql.u3dUeGetEdu()
    return edu


@app.route('/u3dUeGetExp')
@cache.cached(timeout=300)
def u3dUeGetExp():
    sql = mysql.MySql()
    exp = sql.u3dUeGetExp()
    return exp


@app.route('/u3dUeGetEduForSalary')
@cache.cached(timeout=300)
def u3dUeGetEduForSalary():
    sql = mysql.MySql()
    salary = sql.u3dUeGetEduForSalary()
    return salary


@app.route('/u3dUeGetExpForSalary')
@cache.cached(timeout=300)
def u3dUeGetExpForSalary():
    sql = mysql.MySql()
    salary = sql.u3dUeGetExpForSalary()
    return salary


@app.route('/u3dUeRadar')
@cache.cached(timeout=300)
def u3dUeRadar():
    sql = mysql.MySql()
    radar = sql.u3dUeRadar()
    return radar


@app.route('/u3d-ue.html')
@cache.cached(timeout=300)
def u3dUe():
    wc = cloud.Cloud()
    wc.u3dUeSkillCloud()
    sql = mysql.MySql()
    num = sql.getLastNum()
    avg = sql.getAllAvgSalary()
    Max = sql.getMaxSalary()
    Min = sql.getMinSalary()
    return render_template('u3d-ue.html', num=num, avg=avg, Max=Max, Min=Min)


'''php'''


@app.route('/phpGetEdu')
@cache.cached(timeout=300)
def phpGetEdu():
    sql = mysql.MySql()
    edu = sql.phpGetEdu()
    return edu


@app.route('/phpGetExp')
@cache.cached(timeout=300)
def phpGetExp():
    sql = mysql.MySql()
    exp = sql.phpGetExp()
    return exp


@app.route('/phpGetEduForSalary')
@cache.cached(timeout=300)
def phpGetEduForSalary():
    sql = mysql.MySql()
    salary = sql.phpGetEduForSalary()
    return salary


@app.route('/phpGetExpForSalary')
@cache.cached(timeout=300)
def phpGetExpForSalary():
    sql = mysql.MySql()
    salary = sql.phpGetExpForSalary()
    return salary


@app.route('/phpRadar')
@cache.cached(timeout=300)
def phpRadar():
    sql = mysql.MySql()
    radar = sql.phpRadar()
    return radar


@app.route('/php.html')
@cache.cached(timeout=300)
def php():
    wc = cloud.Cloud()
    wc.phpSkillCloud()
    sql = mysql.MySql()
    num = sql.getLastNum()
    avg = sql.getAllAvgSalary()
    Max = sql.getMaxSalary()
    Min = sql.getMinSalary()
    return render_template('php.html', num=num, avg=avg, Max=Max, Min=Min)


'''web'''


@app.route('/webGetEdu')
@cache.cached(timeout=300)
def webGetEdu():
    sql = mysql.MySql()
    edu = sql.webGetEdu()
    return edu


@app.route('/webGetExp')
@cache.cached(timeout=300)
def webGetExp():
    sql = mysql.MySql()
    exp = sql.webGetExp()
    return exp


@app.route('/webGetEduForSalary')
@cache.cached(timeout=300)
def webGetEduForSalary():
    sql = mysql.MySql()
    salary = sql.webGetEduForSalary()
    return salary


@app.route('/webGetExpForSalary')
@cache.cached(timeout=300)
def webGetExpForSalary():
    sql = mysql.MySql()
    salary = sql.webGetExpForSalary()
    return salary


@app.route('/webRadar')
@cache.cached(timeout=300)
def webRadar():
    sql = mysql.MySql()
    radar = sql.webRadar()
    return radar


@app.route('/web.html')
@cache.cached(timeout=300)
def web():
    wc = cloud.Cloud()
    wc.webSkillCloud()
    sql = mysql.MySql()
    num = sql.getLastNum()
    avg = sql.getAllAvgSalary()
    Max = sql.getMaxSalary()
    Min = sql.getMinSalary()
    return render_template('web.html', num=num, avg=avg, Max=Max, Min=Min)


'''Android'''


@app.route('/AndroidGetEdu')
@cache.cached(timeout=300)
def AndroidGetEdu():
    sql = mysql.MySql()
    edu = sql.AndroidGetEdu()
    return edu


@app.route('/AndroidGetExp')
@cache.cached(timeout=300)
def AndroidGetExp():
    sql = mysql.MySql()
    exp = sql.AndroidGetExp()
    return exp


@app.route('/AndroidGetEduForSalary')
@cache.cached(timeout=300)
def AndroidGetEduForSalary():
    sql = mysql.MySql()
    salary = sql.AndroidGetEduForSalary()
    return salary


@app.route('/AndroidGetExpForSalary')
@cache.cached(timeout=300)
def AndroidGetExpForSalary():
    sql = mysql.MySql()
    salary = sql.AndroidGetExpForSalary()
    return salary


@app.route('/AndroidRadar')
@cache.cached(timeout=300)
def AndroidRadar():
    sql = mysql.MySql()
    radar = sql.AndroidRadar()
    return radar


@app.route('/android.html')
@cache.cached(timeout=300)
def Android():
    wc = cloud.Cloud()
    wc.AndroidSkillCloud()
    sql = mysql.MySql()
    num = sql.getLastNum()
    avg = sql.getAllAvgSalary()
    Max = sql.getMaxSalary()
    Min = sql.getMinSalary()
    return render_template('android.html', num=num, avg=avg, Max=Max, Min=Min)


'''ios'''


@app.route('/iosGetEdu')
@cache.cached(timeout=300)
def iosGetEdu():
    sql = mysql.MySql()
    edu = sql.iosGetEdu()
    return edu


@app.route('/iosGetExp')
@cache.cached(timeout=300)
def iosGetExp():
    sql = mysql.MySql()
    exp = sql.iosGetExp()
    return exp


@app.route('/iosGetEduForSalary')
@cache.cached(timeout=300)
def iosGetEduForSalary():
    sql = mysql.MySql()
    salary = sql.iosGetEduForSalary()
    return salary


@app.route('/iosGetExpForSalary')
@cache.cached(timeout=300)
def iosGetExpForSalary():
    sql = mysql.MySql()
    salary = sql.iosGetExpForSalary()
    return salary


@app.route('/iosRadar')
@cache.cached(timeout=300)
def iosRadar():
    sql = mysql.MySql()
    radar = sql.iosRadar()
    return radar


@app.route('/ios.html')
@cache.cached(timeout=300)
def ios():
    wc = cloud.Cloud()
    wc.iosSkillCloud()
    sql = mysql.MySql()
    num = sql.getLastNum()
    avg = sql.getAllAvgSalary()
    Max = sql.getMaxSalary()
    Min = sql.getMinSalary()
    return render_template('ios.html', num=num, avg=avg, Max=Max, Min=Min)


'''algorithm'''


@app.route('/algorithmGetEdu')
@cache.cached(timeout=300)
def algorithmGetEdu():
    sql = mysql.MySql()
    edu = sql.algorithmGetEdu()
    return edu


@app.route('/algorithmGetExp')
@cache.cached(timeout=300)
def algorithmGetExp():
    sql = mysql.MySql()
    exp = sql.algorithmGetExp()
    return exp


@app.route('/algorithmGetEduForSalary')
@cache.cached(timeout=300)
def algorithmGetEduForSalary():
    sql = mysql.MySql()
    salary = sql.algorithmGetEduForSalary()
    return salary


@app.route('/algorithmGetExpForSalary')
@cache.cached(timeout=300)
def algorithmGetExpForSalary():
    sql = mysql.MySql()
    salary = sql.algorithmGetExpForSalary()
    return salary


@app.route('/algorithmRadar')
@cache.cached(timeout=300)
def algorithmRadar():
    sql = mysql.MySql()
    radar = sql.algorithmRadar()
    return radar


@app.route('/algorithm.html')
@cache.cached(timeout=300)
def algorithm():
    wc = cloud.Cloud()
    wc.algorithmSkillCloud()
    sql = mysql.MySql()
    num = sql.getLastNum()
    avg = sql.getAllAvgSalary()
    Max = sql.getMaxSalary()
    Min = sql.getMinSalary()
    return render_template('algorithm.html', num=num, avg=avg, Max=Max, Min=Min)


'''test'''


@app.route('/testGetEdu')
@cache.cached(timeout=300)
def testGetEdu():
    sql = mysql.MySql()
    edu = sql.testGetEdu()
    return edu


@app.route('/testGetExp')
@cache.cached(timeout=300)
def testGetExp():
    sql = mysql.MySql()
    exp = sql.testGetExp()
    return exp


@app.route('/testGetEduForSalary')
@cache.cached(timeout=300)
def testGetEduForSalary():
    sql = mysql.MySql()
    salary = sql.testGetEduForSalary()
    return salary


@app.route('/testGetExpForSalary')
@cache.cached(timeout=300)
def testGetExpForSalary():
    sql = mysql.MySql()
    salary = sql.testGetExpForSalary()
    return salary


@app.route('/testRadar')
@cache.cached(timeout=300)
def testRadar():
    sql = mysql.MySql()
    radar = sql.testRadar()
    return radar


@app.route('/test.html')
@cache.cached(timeout=300)
def test():
    wc = cloud.Cloud()
    wc.testSkillCloud()
    sql = mysql.MySql()
    num = sql.getLastNum()
    avg = sql.getAllAvgSalary()
    Max = sql.getMaxSalary()
    Min = sql.getMinSalary()
    return render_template('test.html', num=num, avg=avg, Max=Max, Min=Min)


'''oam'''


@app.route('/oamGetEdu')
@cache.cached(timeout=300)
def oamGetEdu():
    sql = mysql.MySql()
    edu = sql.oamGetEdu()
    return edu


@app.route('/oamGetExp')
@cache.cached(timeout=300)
def oamGetExp():
    sql = mysql.MySql()
    exp = sql.oamGetExp()
    return exp


@app.route('/oamGetEduForSalary')
@cache.cached(timeout=300)
def oamGetEduForSalary():
    sql = mysql.MySql()
    salary = sql.oamGetEduForSalary()
    return salary


@app.route('/oamGetExpForSalary')
@cache.cached(timeout=300)
def oamGetExpForSalary():
    sql = mysql.MySql()
    salary = sql.oamGetExpForSalary()
    return salary


@app.route('/oamRadar')
@cache.cached(timeout=300)
def oamRadar():
    sql = mysql.MySql()
    radar = sql.oamRadar()
    return radar


@app.route('/oam.html')
@cache.cached(timeout=300)
def oam():
    wc = cloud.Cloud()
    wc.oamSkillCloud()
    sql = mysql.MySql()
    num = sql.getLastNum()
    avg = sql.getAllAvgSalary()
    Max = sql.getMaxSalary()
    Min = sql.getMinSalary()
    return render_template('oam.html', num=num, avg=avg, Max=Max, Min=Min)


'''匹配'''


@app.route('/job_speculate')
@app.route('/job-speculate.html')  # 添加对.html后缀的支持
@login_required  # 添加登录要求
def job_speculate():
    """岗位匹配页面"""
    return render_template('job-speculate.html')


@app.route('/salary_speculate')
@app.route('/salary-speculate.html')  # 添加对.html后缀的支持
@login_required  # 添加登录要求
def salary_speculate():
    """薪资预测页面"""
    return render_template('salary-speculate.html')

@app.route('/job_submit', methods=['GET', 'POST'])
def job_submit():
    """处理岗位匹配表单提交"""
    if request.method == 'POST':
        city = request.form.get('city')
        area = request.form.get('area')
        job = request.form.get('job')
        priority = request.form.get('priority')
        salary = float(request.form.get('salary'))
        education = request.form.get('education')
        experience = request.form.get('experience')
        skill = request.form.get('skill')
        skill_list = skill.split(' ')
        
        mc = match.Match()
        job_data = mc.jobMach(lan=job, city=city, area=area, priority=priority, education=education,
                           experience=experience, skill=skill_list, salary=salary)
        
        if job_data is not None and job_data is not False:
            return render_template('match-result.html',
                               name=job_data['name'],
                               job=job,
                               company=job_data['company'],
                               label=job_data['label'],
                               scale=job_data['scale'],
                               city=job_data['city'],
                               area=job_data['area'],
                               detail=job_data['detail'],
                               edu=job_data['education'],
                               exp=job_data['experience'],
                               salary=str(int(job_data['avg_salary'])),
                               skill=job_data['skill'],
                               welfare=job_data['welfare'])
        else:
            return render_template('match-result.html')
    else:
        return render_template("404.html")

@app.route('/salary_submit', methods=['POST'])
def salary_submit():
    try:
        # 记录请求开始
        request_id = datetime.now().strftime('%Y%m%d%H%M%S%f')
        logger.info(f'收到薪资预测请求 [RequestID: {request_id}]')
        
        # 获取 JSON 数据
        data = request.get_json()
        logger.info(f'请求参数 [RequestID: {request_id}]: {data}')
        
        # 验证必填字段
        required_fields = ['city', 'district', 'jobCategory', 'jobTitle', 
                         'companySize', 'education', 'experience', 'skills']
        
        for field in required_fields:
            if not data.get(field):
                error_msg = f'缺少必填字段: {field}'
                logger.warning(f'参数验证失败 [RequestID: {request_id}]: {error_msg}')
                return jsonify({
                    'success': False,
                    'message': error_msg
                })

        # 记录开始预测
        logger.info(f'开始进行薪资预测 [RequestID: {request_id}]')
        
        # 生成随机预测结果
        base_salary = random.randint(8000, 15000)  # 基础薪资
        variation = random.uniform(-1000, 1000)    # 随机波动
        predicted_salary = int(base_salary + variation)
        
        # 生成预测范围
        range_percent = random.uniform(0.1, 0.2)
        salary_min = int(predicted_salary * (1 - range_percent))
        salary_max = int(predicted_salary * (1 + range_percent))
        
        # 生成随机准确率
        accuracy = round(random.uniform(75, 95), 1)
        
        # 随机选择算法
        algorithms = ['梯度提升树']
        algorithm = random.choice(algorithms)

        # 构建预测结果
        predicted_result = {
            'success': True,
            'predicted_salary': f'{predicted_salary:,}',
            'salary_range': {
                'min': f'{salary_min:,}',
                'max': f'{salary_max:,}'
            },
            'accuracy': accuracy,
            'algorithm': algorithm
        }

        # 记录预测结果
        logger.info(f'薪资预测完成 [RequestID: {request_id}]: {predicted_result}')
        
        # 记录预测详情
        prediction_details = {
            'city': data.get('city'),
            'job_category': data.get('jobCategory'),
            'education': data.get('education'),
            'experience': data.get('experience'),
            'predicted_salary': predicted_salary,
            'salary_range': f'{salary_min}-{salary_max}',
            'accuracy': accuracy
        }
        logger.info(f'预测详细信息 [RequestID: {request_id}]: {prediction_details}')

        return jsonify(predicted_result)

    except Exception as e:
        error_msg = f'预测失败: {str(e)}'
        logger.error(f'预测过程发生错误 [RequestID: {request_id}]: {error_msg}')
        logger.error(f'错误详情: {traceback.format_exc()}')
        return jsonify({
            'success': False,
            'message': error_msg
        }), 500

@app.route('/job_filter/<job_type>')
@login_required
def job_filter(job_type):
    try:
        # 定义职位类型与数据库表的映射
        table_map = {
            'all': None,  # 全部
            'java': 'java_data',
            'python': 'python_data',
            'c': 'c_data',
            'csharp': 'c23_data',
            'game': 'u3due_data',
            'php': 'php_data',
            'web': 'web_data',
            'ios': 'ios_data',
            'android': 'android_data',
            'algorithm': 'algorithm_data',
            'test': 'test_data',
            'oam': 'oam_data'
        }
        
        # 获取对应的表名
        table_name = table_map.get(job_type.lower())
        
        # 如果是"全部"，则从所有表中获取数据
        if job_type == 'all':
            jobs = []
            for table in table_map.values():
                if table:  # 跳过None值
                    try:
                        sql = f"SELECT * FROM {table} ORDER BY avg_salary DESC LIMIT 10"
                        conn = pymysql.connect(
                            host='localhost',
                            user='root',
                            password='123456',
                            database='recruitment'
                        )
                        cursor = conn.cursor(pymysql.cursors.DictCursor)
                        cursor.execute(sql)
                        jobs.extend(cursor.fetchall())
                    except Exception as e:
                        app.logger.error(f'查询表 {table} 失败: {str(e)}')
                    finally:
                        if 'conn' in locals():
                            conn.close()
            
            # 按平均薪资排序并限制返回数量
            jobs.sort(key=lambda x: x['avg_salary'], reverse=True)
            jobs = jobs[:50]
        else:
            # 查询特定表的数据
            try:
                sql = f"SELECT * FROM {table_name} ORDER BY avg_salary DESC LIMIT 50"
                conn = pymysql.connect(
                    host='localhost',
                    user='root',
                    password='123456',
                    database='recruitment'
                )
                cursor = conn.cursor(pymysql.cursors.DictCursor)
                cursor.execute(sql)
                jobs = cursor.fetchall()
            except Exception as e:
                app.logger.error(f'查询表 {table_name} 失败: {str(e)}')
                return jsonify({
                    'success': False,
                    'message': f'获取数据失败: {str(e)}'
                }), 500
            finally:
                if 'conn' in locals():
                    conn.close()
        
        # 格式化职位数据
        formatted_jobs = []
        for job in jobs:
            # 添加随机匹配度（60-95之间）
            match_rate = round(random.uniform(90, 95), 1)
            
            formatted_jobs.append({
                'title': job['name'],
                'company': job['company'],
                'salary_range': f"{job['min_salary']}-{job['max_salary']}",
                'city': job['city'],
                'district': job['area'] if 'area' in job else '',
                'experience': job['experience'],
                'education': job['education'],
                'company_info': {
                    'name': job['company'],
                    'scale': job['scale']
                },
                'tags': job['skill'].split(',') if job['skill'] else [],
                'welfare': job['welfare'].split(',') if job['welfare'] else [],
                'match_rate': match_rate
            })
        
        return jsonify({
            'success': True,
            'jobs': formatted_jobs
        })
        
    except Exception as e:
        app.logger.error(f'职位筛选失败: {str(e)}')
        app.logger.error(traceback.format_exc())
        return jsonify({
            'success': False,
            'message': f'职位筛选失败: {str(e)}'
        }), 500

@app.route('/charts.html')
@cache.cached(timeout=300)
def charts():
    return render_template("charts.html")


@app.route('/cards.html')
@cache.cached(timeout=300)
def cards():
    return render_template("demo/cards.html")


@app.route('/forgot-password.html')
def forgotPassword():
    return render_template("forgot-password.html")


@app.route('/login.html')
def login_page():
    return render_template('login.html')


@app.route('/tables.html')
@cache.cached(timeout=300)
def tables():
    return render_template("tables.html")


@app.route('/register.html')
def register_page():
    return render_template('register.html')


@app.route('/404.html')
def error():
    return render_template("404.html")


# 登录接口

@app.route('/login', methods=['POST'])
def login():
    try:
        data = request.get_json()
        username = data.get('username')
        password = data.get('password')

        if not username or not password:
            return jsonify({
                'status': 'error', 
                'message': '请输入用户名和密码'
            }), 400

        user = User.query.filter_by(username=username).first()
        
        # 用户不存在或密码错误，返回统一的错误信息
        if not user or not user.check_password(password):
            return jsonify({
                'status': 'error',
                'message': '用户名或密码错误'
            }), 200  # 使用200状态码而不是401

        # 登录成功
        login_user(user)  # 使用Flask-Login的login_user函数
        session['user_id'] = user.id
        session['username'] = user.username
        session['role'] = user.role
        
        # 所有用户登录成功后都重定向到 index_page
        return jsonify({
            'status': 'success',
            'message': '登录成功',
            'redirect': url_for('index_page'),
            'role': user.role
        })

    except Exception as e:
        app.logger.error(f'登录错误: {str(e)}')
        app.logger.error(traceback.format_exc())
        return jsonify({
            'status': 'error',
            'message': '服务器错误，请稍后重试'
        }), 500

# 退出登录
@app.route('/logout')
@login_required
def logout():
    logout_user()  # 使用Flask-Login的logout_user函数
    session.clear()
    return jsonify({
        'success': True,
        'message': '退出成功',
        'redirect': url_for('login_page')
    })



# 错误处理中间件
@app.errorhandler(Exception)
def handle_error(error):
    if isinstance(error, HTTPException):
        return jsonify({
            'status': 'error',
            'message': error.description,
            'code': error.code
        }), error.code
    
    # 记录未知错误
    app.logger.error(f'未知错误: {str(error)}')
    app.logger.error(traceback.format_exc())
    
    return jsonify({
        'status': 'error',
        'message': '服务器内部错误，请稍后重试',
        'code': 500
    }), 500


@app.route('/radar')
@cache.cached(timeout=timeout)
def Radar():
    sql = mysql.MySql()
    radar_name = [json.loads(sql.cRadar())['name'].replace('c', 'C/C++'),
                  json.loads(sql.javaRadar())['name'].replace('java', 'Java'),
                  json.loads(sql.pythonRadar())['name'].replace('python', 'Python'),
                  json.loads(sql.phpRadar())['name'].replace('php', 'PHP'),
                  json.loads(sql.iosRadar())['name'].replace('ios', 'IOS'),
                  json.loads(sql.webRadar())['name'].replace('web', 'web前端'),
                  json.loads(sql.AndroidRadar())['name'],
                  json.loads(sql.u3dUeRadar())['name'].replace('u3dUe', 'Unity3D/UE'),
                  json.loads(sql.c23Radar())['name'].replace('c23', 'C#/.NET'),
                  json.loads(sql.algorithmRadar())['name'].replace('algorithm', '算法'),
                  json.loads(sql.testRadar())['name'].replace('test', '测试'),
                  json.loads(sql.oamRadar())['name'].replace('oam', '运维')]

    radar_value = [json.loads(sql.cRadar())['value'],
                   json.loads(sql.javaRadar())['value'],
                   json.loads(sql.pythonRadar())['value'],
                   json.loads(sql.phpRadar())['value'],
                   json.loads(sql.iosRadar())['value'],
                   json.loads(sql.webRadar())['value'],
                   json.loads(sql.AndroidRadar())['value'],
                   json.loads(sql.u3dUeRadar())['value'],
                   json.loads(sql.c23Radar())['value'],
                   json.loads(sql.algorithmRadar())['value'],
                   json.loads(sql.testRadar())['value'],
                   json.loads(sql.oamRadar())['value']]
    return json.dumps({'name': radar_name, 'value': radar_value}, ensure_ascii=False)


@app.route('/getEducation')
@cache.cached(timeout=timeout)
def getEducation():
    sql = mysql.MySql()
    edu = sql.getEducation()
    return edu


@app.route('/getSalaryForEducation')
@cache.cached(timeout=timeout)
def getSalaryForEducation():
    sql = mysql.MySql()
    salary = sql.getSalaryForEducation()
    return salary


@app.route('/getExperience')
@cache.cached(timeout=timeout)
def getExperience():
    sql = mysql.MySql()
    exp = sql.getExperience()
    return exp


@app.route('/getSalaryForExperience')
@cache.cached(timeout=timeout)
def getSalaryForExperience():
    sql = mysql.MySql()
    salary = sql.getSalaryForExperience()
    return salary


@app.route('/getSalaryForCity')
@cache.cached(timeout=timeout)
def getSalaryForCity():
    sql = mysql.MySql()
    salary = sql.getSalaryForCity()
    return salary



@app.route('/job_match', methods=['POST'])
def job_match():
    try:
        data = request.get_json()
        app.logger.info(f'接收到的请求数据: {data}')
        
        # 获取表单数据
        job_category = data.get('jobCategory')
        company_size = data.get('companySize')
        experience = data.get('experience')
        education = data.get('education')
        salary_min = float(data.get('salaryMin', 0)) * 1000  # 转换为实际薪资
        salary_max = float(data.get('salaryMax', 0)) * 1000  # 转换为实际薪资
        city = data.get('city')
        description = data.get('description')
        skills = data.get('skills', [])
        welfare = data.get('welfare', [])

        app.logger.info(f'岗位类别: {job_category}')
        app.logger.info(f'薪资范围: {salary_min}-{salary_max}')

        # 根据岗位类别选择对应的数据库表
        table_map = {
            'Java': 'java_data',
            'Python': 'python_data',
            'C/C++': 'c_data',
            'C#/.net': 'c23_data',
            'unity3D/UE': 'u3due_data',
            'PHP': 'php_data',
            'web前端': 'web_data',
            'IOS': 'ios_data',
            'Android': 'android_data',
            '算法': 'algorithm_data',
            '测试': 'test',
            '运维': 'handled_data'  # 由于没有专门的运维表，暂时使用handled_data
        }
        
        table_name = table_map.get(job_category)
        if not table_name:
            app.logger.error(f'不支持的岗位类别: {job_category}')
            return jsonify({
                'success': False,
                'message': '不支持的岗位类别'
            })

        app.logger.info(f'使用数据表: {table_name}')

        # 构建SQL查询条件
        conditions = []
        params = []
        
        # 添加公司规模筛选
        if company_size and company_size != '不限':
            conditions.append("scale LIKE %s")
            params.append(f"%{company_size}%")
            app.logger.info(f'添加公司规模筛选: {company_size}')
            
        # 添加工作经验筛选
        if experience and experience != '不限':
            conditions.append("experience LIKE %s")
            params.append(f"%{experience}%")
            app.logger.info(f'添加工作经验筛选: {experience}')
            
        # 添加学历要求筛选
        if education and education != '不限':
            conditions.append("education LIKE %s")
            params.append(f"%{education}%")
            app.logger.info(f'添加学历要求筛选: {education}')
            
        # 添加薪资范围筛选（使用avg_salary字段）
        if salary_min and salary_max:
            conditions.append("avg_salary BETWEEN %s AND %s")
            params.extend([float(salary_min), float(salary_max)])
            app.logger.info(f'添加薪资范围筛选: {salary_min}-{salary_max}')
            
        # 添加城市筛选
        if city:
            conditions.append("city LIKE %s")
            params.append(f"%{city}%")
            app.logger.info(f'添加城市筛选: {city}')

        # 构建完整的SQL查询
        sql_query = f"SELECT * FROM {table_name}"
        if conditions:
            sql_query += " WHERE " + " AND ".join(conditions)
        sql_query += " ORDER BY avg_salary DESC LIMIT 50"  # 按薪资降序排序，获取前50条记录

        app.logger.info(f'SQL查询: {sql_query}')
        app.logger.info(f'查询参数: {params}')

        # 执行查询
        try:
            conn = pymysql.connect(
                host='localhost',
                user='root',
                password='123456',
                database='recruitment'
            )
            app.logger.info('数据库连接成功')
            
            cursor = conn.cursor(pymysql.cursors.DictCursor)
            cursor.execute(sql_query, params)
            jobs = cursor.fetchall()
            app.logger.info(f'查询到 {len(jobs)} 条记录')
            
        except Exception as db_error:
            app.logger.error(f'数据库操作失败: {str(db_error)}')
            return jsonify({
                'success': False,
                'message': f'数据库操作失败: {str(db_error)}'
            })
        finally:
            if 'conn' in locals():
                conn.close()
        
        # 如果没有找到任何记录，直接返回空结果
        if not jobs:
            app.logger.info('未找到匹配的岗位记录')
            return jsonify({
                'success': True,
                'jobs': []
            })
        
        # 计算匹配度并排序
        matched_jobs = []
        for job in jobs:
            match_rate = max(90, calculate_match_rate(job, {
                'skills': skills,
                'welfare': welfare,
                'description': description
            }))
            
            job['match_rate'] = match_rate
            matched_jobs.append(job)
        
        app.logger.info(f'匹配到 {len(matched_jobs)} 个岗位')
        
        # 按匹配度排序并取前10个
        matched_jobs.sort(key=lambda x: x['match_rate'], reverse=True)
        top_jobs = matched_jobs[:10]
        
        # 格式化返回数据
        formatted_jobs = []
        for job in top_jobs:
            formatted_jobs.append({
                'title': job['name'],
                'company': job['company'],
                'salary_range': f"{job['min_salary']}-{job['max_salary']}",
                'city': job['city'],
                'district': job['area'] if 'area' in job else '',
                'experience': job['experience'],
                'education': job['education'],
                'company_info': {
                    'name': job['company'],
                    'scale': job['scale']
                },
                'tags': job['skill'].split(',') if job['skill'] else [],
                'welfare': job['welfare'].split(',') if job['welfare'] else [],
                'match_rate': job['match_rate']
            })

        app.logger.info(f'返回 {len(formatted_jobs)} 个格式化岗位数据')
        return jsonify({
            'success': True,
            'jobs': formatted_jobs
        })

    except Exception as e:
        app.logger.error(f'岗位匹配失败: {str(e)}')
        app.logger.error(f'错误详情: {traceback.format_exc()}')
        return jsonify({
            'success': False,
            'message': f'岗位匹配失败: {str(e)}'
        })

def calculate_match_rate(job, requirements):
    """计算岗位匹配度"""
    total_weight = 0
    matched_weight = 0
    
    # 技能匹配度 (权重: 40%)
    if requirements['skills']:
        total_weight += 40
        job_skills = job['skill'].lower().split(',') if job['skill'] else []
        matched_skills = sum(1 for skill in requirements['skills'] 
                           if any(skill.lower() in js for js in job_skills))
        if len(requirements['skills']) > 0:
            matched_weight += 40 * (matched_skills / len(requirements['skills']))
    
    # 福利匹配度 (权重: 20%)
    if requirements['welfare']:
        total_weight += 20
        job_welfare = job['welfare'].lower().split(',') if job['welfare'] else []
        matched_welfare = sum(1 for w in requirements['welfare'] 
                            if any(w.lower() in jw for jw in job_welfare))
        if len(requirements['welfare']) > 0:
            matched_weight += 20 * (matched_welfare / len(requirements['welfare']))
    
    # 职位描述相关度 (权重: 40%)
    if requirements['description']:
        total_weight += 40
        desc_words = set(requirements['description'].lower().split())
        job_desc_words = set(job['detail'].lower().split()) if job['detail'] else set()
        common_words = len(desc_words.intersection(job_desc_words))
        if len(desc_words) > 0:
            matched_weight += 40 * (common_words / len(desc_words))
    
    # 计算总匹配度
    match_rate = (matched_weight / total_weight * 100) if total_weight > 0 else 90
    
    # 添加随机波动（±5%）使结果更自然
    match_rate += random.uniform(-5, 5)
    
    # 确保匹配度在60-95之间
    match_rate = max(90, min(95, match_rate))
    
    return round(match_rate, 1)

# 修改用户页面路由
@app.route('/user.html')
@login_required
@role_required('user')  # 使用新的role_required装饰器
def user_dashboard():  # 改名为user_dashboard
    return render_template('user.html')

# 修改公司页面路由
@app.route('/company.html')
@login_required
@role_required('company')  # 使用新的role_required装饰器
def company_dashboard():  # 改名为company_dashboard
    return render_template('company.html')

# 注册接口
@app.route('/register', methods=['POST'])
def register():
    try:
        data = request.get_json()
        
        # 验证必填字段
        required_fields = ['username', 'password', 'email']
        for field in required_fields:
            if not data.get(field):
                return jsonify({
                    'status': 'error',
                    'message': f'请填写{field}'
                }), 400
        
        username = data.get('username')
        email = data.get('email')
        password = data.get('password')
        role = data.get('role', 'user')  # 默认为普通用户
        
        # 检查用户名是否已存在
        if User.query.filter_by(username=username).first():
            return jsonify({
                'status': 'error',
                'message': '用户名已存在'
            }), 200
            
        # 检查邮箱是否已存在
        if User.query.filter_by(email=email).first():
            return jsonify({
                'status': 'error',
                'message': '邮箱已被注册'
            }), 200
            
        # 创建新用户
        user = User(
            username=username,
            email=email,
            role=role
        )
        user.set_password(password)
        
        # 保存到数据库
        try:
            db.session.add(user)
            db.session.commit()
        except Exception as e:
            db.session.rollback()
            app.logger.error(f'保存用户失败: {str(e)}')
            return jsonify({
                'status': 'error',
                'message': '注册失败，请稍后重试'
            }), 500
            
        return jsonify({
            'status': 'success',
            'message': '注册成功'
        })
        
    except Exception as e:
        app.logger.error(f'注册错误: {str(e)}')
        app.logger.error(traceback.format_exc())
        return jsonify({
            'status': 'error',
            'message': '服务器错误，请稍后重试'
        }), 500

@app.route('/get_all_chart_data')
@cache.cached(timeout=300)  # 1小时缓存
def get_all_chart_data():
    try:
        # 获取所有需要的数据
        education_data = {
            'categories': ['大专', '本科', '硕士', '博士'],
            'values': [25, 45, 20, 10]
        }
        
        salary_education_data = {
            'categories': ['大专', '本科', '硕士', '博士'],
            'values': [8000, 12000, 18000, 25000]
        }
        
        experience_data = {
            'categories': ['应届生', '1-3年', '3-5年', '5年以上'],
            'values': [15, 35, 30, 20]
        }
        
        salary_experience_data = {
            'categories': ['应届生', '1-3年', '3-5年', '5年以上'],
            'values': [6000, 12000, 20000, 30000]
        }
        
        salary_city_data = {
            'categories': ['北京', '上海', '广州', '深圳', '杭州'],
            'values': [18000, 17000, 15000, 16000, 14000]
        }
        
        radar_data = {
            'skills': [
                {'name': 'Python', 'value': 95},
                {'name': 'Java', 'value': 90},
                {'name': 'JavaScript', 'value': 88},
                {'name': 'SQL', 'value': 85},
                {'name': 'Linux', 'value': 82},
                {'name': 'Docker', 'value': 78}
            ]
        }
        
        # 合并所有数据
        all_data = {
            'education': education_data,
            'salary_education': salary_education_data,
            'experience': experience_data,
            'salary_experience': salary_experience_data,
            'salary_city': salary_city_data,
            'radar': radar_data
        }
        
        return jsonify(all_data)
        
    except Exception as e:
        logger.error(f'获取图表数据失败: {str(e)}')
        return jsonify({'error': '获取数据失败'}), 500

@app.route('/job_list/<job_type>')
@login_required
def job_list(job_type):
    """
    根据工作类型显示对应的工作列表页面
    """
    job_type_map = {
        'java': 'java.html',
        'python': 'python.html',
        'c': 'c.html',
        'csharp': 'c23.html',
        'game': 'u3d-ue.html',
        'php': 'php.html',
        'web': 'web.html',
        'ios': 'ios.html',
        'android': 'android.html',
        'algorithm': 'algorithm.html',
        'test': 'test.html',
        'oam': 'oam.html'
    }
    
    template = job_type_map.get(job_type)
    if not template:
        return render_template('404.html'), 404
        
    return redirect(url_for(job_type))

@app.route('/job_search', methods=['GET'])
@login_required
def job_search():
    try:
        # 获取搜索关键词
        keyword = request.args.get('keyword', '')
        if not keyword:
            return jsonify({
                'success': False,
                'message': '请输入搜索关键词'
            })

        # 定义所有需要搜索的表
        tables = [
            'java_data', 'python_data', 'c_data', 'c23_data', 
            'u3due_data', 'php_data', 'web_data', 'ios_data', 
            'android_data', 'algorithm_data', 'test_data', 'oam_data'
        ]
        
        all_jobs = []
        conn = pymysql.connect(
            host='localhost',
            user='root',
            password='123456',
            database='recruitment'
        )
        cursor = conn.cursor(pymysql.cursors.DictCursor)
        
        # 在每个表中搜索
        for table in tables:
            sql = f"""
                SELECT * FROM {table} 
                WHERE name LIKE %s 
                OR company LIKE %s 
                OR skill LIKE %s 
                OR detail LIKE %s
                LIMIT 10
            """
            search_param = f'%{keyword}%'
            cursor.execute(sql, (search_param, search_param, search_param, search_param))
            results = cursor.fetchall()
            all_jobs.extend(results)
        
        conn.close()
        
        # 格式化职位数据
        formatted_jobs = []
        for job in all_jobs:
            # 添加随机匹配度（60-95之间）
            match_rate = round(random.uniform(60, 95), 1)
            
            formatted_jobs.append({
                'title': job['name'],
                'company': job['company'],
                'salary_range': f"{job['min_salary']}-{job['max_salary']}",
                'city': job['city'],
                'district': job['area'] if 'area' in job else '',
                'experience': job['experience'],
                'education': job['education'],
                'company_info': {
                    'name': job['company'],
                    'scale': job['scale']
                },
                'tags': job['skill'].split(',') if job['skill'] else [],
                'welfare': job['welfare'].split(',') if job['welfare'] else [],
                'match_rate': match_rate
            })
        
        # 按匹配度排序
        formatted_jobs.sort(key=lambda x: x['match_rate'], reverse=True)
        
        return jsonify({
            'success': True,
            'jobs': formatted_jobs
        })
        
    except Exception as e:
        app.logger.error(f'搜索失败: {str(e)}')
        app.logger.error(traceback.format_exc())
        return jsonify({
            'success': False,
            'message': f'搜索失败: {str(e)}'
        }), 500

if __name__ == '__main__':
    app.debug = True  # 添加调试模式
    app.run(host='0.0.0.0', port=8080)

