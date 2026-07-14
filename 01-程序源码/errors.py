"""
错误处理模块
"""
from flask import render_template, jsonify, request

def register_error_handlers(app):
    """注册错误处理器"""
    
    @app.errorhandler(404)
    def not_found_error(error):
        """处理404错误"""
        if request.path.startswith('/api/'):
            return jsonify({
                'error': 'Not Found',
                'message': '请求的资源不存在'
            }), 404
        return render_template('errors/404.html'), 404

    @app.errorhandler(500)
    def internal_error(error):
        """处理500错误"""
        app.logger.error(f'服务器错误: {str(error)}', exc_info=True)
        if request.path.startswith('/api/'):
            return jsonify({
                'error': 'Internal Server Error',
                'message': '服务器内部错误'
            }), 500
        return render_template('errors/500.html'), 500

    @app.errorhandler(403)
    def forbidden_error(error):
        """处理403错误"""
        if request.path.startswith('/api/'):
            return jsonify({
                'error': 'Forbidden',
                'message': '没有权限访问此资源'
            }), 403
        return render_template('errors/403.html'), 403

    @app.errorhandler(401)
    def unauthorized_error(error):
        """处理401错误"""
        if request.path.startswith('/api/'):
            return jsonify({
                'error': 'Unauthorized',
                'message': '需要登录后才能访问'
            }), 401
        return render_template('errors/401.html'), 401 