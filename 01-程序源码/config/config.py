# 配置文件
import os

class Config:
    """基础配置"""
    # 应用配置
    SECRET_KEY = os.environ.get('SECRET_KEY', 'your-secret-key-here')
    HOST = '0.0.0.0'
    PORT = 8080
    DEBUG = False
    
    # 数据库配置
    SQLALCHEMY_DATABASE_URI = 'sqlite:///users.db'
    SQLALCHEMY_TRACK_MODIFICATIONS = False
    
    # 缓存配置
    CACHE_TYPE = 'simple'
    CACHE_DEFAULT_TIMEOUT = 300
    
    # 静态文件配置
    STATIC_FOLDER = 'static'
    TEMPLATE_FOLDER = 'templates'
    
    # 日志配置
    LOG_LEVEL = 'INFO'
    LOG_FORMAT = '%(asctime)s - %(name)s - %(levelname)s - %(message)s'
    LOG_DIR = 'logs'
    
    # 模型配置
    MODEL_DIR = 'models'
    MODEL_CONFIGS = {
        'job_classifier': {
            'model_path': os.path.join('models', 'job_classifier'),
            'model_class': 'JobClassifier',
            'model_module': 'model.job_classifier'
        },
        'salary_predictor': {
            'model_path': os.path.join('models', 'salary_predictor'),
            'model_class': 'SalaryPredictor',
            'model_module': 'model.salary_predictor'
        }
    }

class DevelopmentConfig(Config):
    """开发环境配置"""
    DEBUG = True
    LOG_LEVEL = 'DEBUG'
    
    # 开发环境可以使用更简单的密钥
    SECRET_KEY = 'dev-key'

class ProductionConfig(Config):
    """生产环境配置"""
    # 生产环境必须设置密钥
    SECRET_KEY = os.environ.get('SECRET_KEY')
    
    # 生产环境使用更严格的日志级别
    LOG_LEVEL = 'WARNING'
    
    # 生产环境缓存配置
    CACHE_TYPE = 'redis'
    CACHE_REDIS_URL = os.environ.get('REDIS_URL', 'redis://localhost:6379/0')

class TestingConfig(Config):
    """测试环境配置"""
    TESTING = True
    DEBUG = True
    
    # 使用内存数据库进行测试
    SQLALCHEMY_DATABASE_URI = 'sqlite:///:memory:'
    
    # 禁用CSRF保护便于测试
    WTF_CSRF_ENABLED = False

# 配置映射
config = {
    'development': DevelopmentConfig,
    'production': ProductionConfig,
    'testing': TestingConfig,
    'default': DevelopmentConfig
}

def get_config():
    """获取当前环境的配置"""
    env = os.environ.get('FLASK_ENV', 'development')
    return config.get(env, config['default']) 