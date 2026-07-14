"""
Flask扩展初始化模块
用于集中管理所有Flask扩展的初始化
"""

from flask_caching import Cache
from flask_mail import Mail
from flask_login import LoginManager
from flask_sqlalchemy import SQLAlchemy
from flask_wtf.csrf import CSRFProtect
from flask_limiter import Limiter
from flask_limiter.util import get_remote_address
from flask_migrate import Migrate

# 初始化扩展实例
db = SQLAlchemy()
migrate = Migrate()
mail = Mail()
login_manager = LoginManager()
csrf = CSRFProtect()
cache = Cache()
limiter = Limiter(
    key_func=get_remote_address,
    storage_uri="memory://",  # 临时使用内存存储
    default_limits=["200 per day", "50 per hour"]
)

def init_extensions(app):
    """初始化所有Flask扩展"""
    # 配置缓存
    cache_config = {
        'CACHE_TYPE': app.config.get('CACHE_TYPE', 'simple'),
        'CACHE_DEFAULT_TIMEOUT': app.config.get('CACHE_DEFAULT_TIMEOUT', 300)
    }
    
    # 如果使用Redis，添加Redis配置
    if cache_config['CACHE_TYPE'] == 'redis':
        cache_config['CACHE_REDIS_URL'] = app.config.get('CACHE_REDIS_URL')
    
    cache.init_app(app, config=cache_config)
    
    # 配置邮件
    mail.init_app(app)
    
    # 配置登录管理器
    login_manager.init_app(app)
    login_manager.login_view = 'login_page'
    login_manager.login_message = '请先登录'
    login_manager.login_message_category = 'info'
    
    # 配置CSRF保护
    csrf.init_app(app)
    
    # 配置数据库
    db.init_app(app)
    migrate.init_app(app, db)
    
    # 配置请求限制器
    limiter.init_app(app) 