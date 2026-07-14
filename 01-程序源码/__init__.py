# app package 
from flask import Flask
from flask_sqlalchemy import SQLAlchemy
from flask_caching import Cache
from flask_mail import Mail
from flask_limiter import Limiter
from flask_limiter.util import get_remote_address
from flask_wtf.csrf import CSRFProtect
from flask_migrate import Migrate
from flask_login import LoginManager
import logging
from logging.handlers import RotatingFileHandler
import os

from app.config import config

# 初始化扩展
db = SQLAlchemy()
cache = Cache()
mail = Mail()
limiter = Limiter(key_func=get_remote_address)
csrf = CSRFProtect()
migrate = Migrate()
login_manager = LoginManager()

def create_app(config_name='development'):
    """创建Flask应用实例"""
    app = Flask(__name__)
    
    # 加载配置
    app.config.from_object(config[config_name])
    
    # 初始化扩展
    from app.extensions import init_extensions
    init_extensions(app)
    
    # 初始化数据库迁移
    migrate.init_app(app, db)
    
    # 配置日志
    if not app.debug and not app.testing:
        if not os.path.exists('logs'):
            os.mkdir('logs')
            
        file_handler = RotatingFileHandler(
            'logs/app.log',
            maxBytes=10240,
            backupCount=10
        )
        file_handler.setFormatter(logging.Formatter(
            '%(asctime)s %(levelname)s: %(message)s '
            '[in %(pathname)s:%(lineno)d]'
        ))
        file_handler.setLevel(logging.INFO)
        app.logger.addHandler(file_handler)
        
        app.logger.setLevel(logging.INFO)
        app.logger.info('应用启动')
    
    # 配置登录管理器
    login_manager.login_view = 'auth.login'
    login_manager.login_message = '请先登录'
    login_manager.login_message_category = 'info'
    
    # 注册错误处理器
    from app.errors import register_error_handlers
    register_error_handlers(app)
    
    # 注册命令行命令
    from app.commands import register_commands
    register_commands(app)
    
    # 注册蓝图
    from app.routes import init_app
    init_app(app)
    
    # 导入模型
    from app.models import User, Job
    
    return app

# 创建应用实例
app = create_app()

# 导入模型
from app.models import User, Job