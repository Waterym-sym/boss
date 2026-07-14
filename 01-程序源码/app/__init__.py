"""
App package initialization
"""

from flask import Flask
from flask_sqlalchemy import SQLAlchemy
from flask_caching import Cache

# 初始化扩展
db = SQLAlchemy()
cache = Cache()

def create_app():
    app = Flask(__name__)
    
    # 配置应用
    app.config['SQLALCHEMY_DATABASE_URI'] = 'sqlite:///users.db'
    app.config['SQLALCHEMY_TRACK_MODIFICATIONS'] = False
    app.config['CACHE_TYPE'] = 'simple'
    
    # 初始化扩展
    db.init_app(app)
    cache.init_app(app)
    
    return app 