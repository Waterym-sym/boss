"""
装饰器模块
"""
from functools import wraps
from flask import session, redirect, url_for, jsonify, request, current_app, abort
from flask_login import current_user
from app.extensions import limiter
import time

def login_required(f):
    """登录要求装饰器"""
    @wraps(f)
    def decorated_function(*args, **kwargs):
        if not current_user.is_authenticated:
            return current_app.login_manager.unauthorized()
        return f(*args, **kwargs)
    return decorated_function

def monitor_performance(f):
    """性能监控装饰器"""
    @wraps(f)
    def decorated_function(*args, **kwargs):
        start_time = time.time()
        
        try:
            result = f(*args, **kwargs)
            
            # 计算执行时间
            execution_time = time.time() - start_time
            
            # 记录性能指标
            current_app.logger.info(
                f"性能监控 - 函数: {f.__name__}, "
                f"执行时间: {execution_time:.2f}秒"
            )
            
            return result
            
        except Exception as e:
            # 记录错误信息
            current_app.logger.error(
                f"函数执行出错 - {f.__name__}: {str(e)}", 
                exc_info=True
            )
            raise
            
    return decorated_function 