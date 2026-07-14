# 邮件发送
from flask import current_app, render_template
from flask_mail import Message
from threading import Thread
from app import mail

def send_async_email(app, msg):
    """异步发送邮件"""
    with app.app_context():
        mail.send(msg)

def send_email(subject, recipients, template, **kwargs):
    """发送邮件
    
    Args:
        subject: 邮件主题
        recipients: 收件人列表
        template: 邮件模板名称
        **kwargs: 传递给模板的参数
    """
    app = current_app._get_current_object()
    msg = Message(
        subject,
        sender=app.config['MAIL_DEFAULT_SENDER'],
        recipients=recipients
    )
    msg.html = render_template(f'email/{template}.html', **kwargs)
    
    # 异步发送
    Thread(target=send_async_email, args=(app, msg)).start()

def send_reset_email(email, token):
    """发送密码重置邮件
    
    Args:
        email: 收件人邮箱
        token: 重置令牌
    """
    send_email(
        '重置您的密码',
        [email],
        'reset_password',
        token=token
    ) 