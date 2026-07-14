"""
数据库配置文件
"""

from sqlalchemy.pool import QueuePool
from urllib.parse import quote_plus

# 默认配置
DEFAULT_CONFIG = {
    'host': 'localhost',
    'user': 'root',
    'password': '123456',  # 请修改为您的实际密码
    'db': 'boss_jobs',  # boss_jobs数据库
    'port': 3306,
    'charset': 'utf8mb4',
    'pool_size': 5,  # 连接池大小
    'max_overflow': 10,  # 最大额外连接数
    'pool_timeout': 30,  # 连接池超时时间（秒）
    'pool_recycle': 1800,  # 连接回收时间（秒）
}

# 测试配置
TEST_CONFIG = {
    'host': 'localhost',
    'user': 'root',
    'password': '123456',
    'db': 'boss_jobs',
    'port': 3306,
    'charset': 'utf8mb4',
    'pool_size': 2,
    'max_overflow': 5,
    'pool_timeout': 10,
    'pool_recycle': 300,
}

# 开发配置
DEV_CONFIG = {
    'host': 'localhost',
    'user': 'root',
    'password': '123456',
    'db': 'boss_jobs',
    'port': 3306,
    'charset': 'utf8mb4',
    'pool_size': 3,
    'max_overflow': 7,
    'pool_timeout': 20,
    'pool_recycle': 600,
}

def get_db_config(env='default'):
    """获取数据库配置"""
    configs = {
        'default': DEFAULT_CONFIG,
        'test': TEST_CONFIG,
        'dev': DEV_CONFIG
    }
    config = configs.get(env, DEFAULT_CONFIG)
    
    # 构建SQLAlchemy引擎配置
    engine_config = {
        'pool_size': config['pool_size'],
        'max_overflow': config['max_overflow'],
        'pool_timeout': config['pool_timeout'],
        'pool_recycle': config['pool_recycle'],
        'poolclass': QueuePool
    }
    
    # 处理密码中的特殊字符
    password = quote_plus(config['password'])
    
    # 构建连接URL
    url = f"mysql+pymysql://{config['user']}:{password}@{config['host']}:{config['port']}/{config['db']}?charset={config['charset']}"
    
    return {
        'url': url,
        'engine_config': engine_config
    } 