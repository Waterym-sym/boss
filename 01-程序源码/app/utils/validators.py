# 验证器
import re

def validate_email(email):
    """验证邮箱格式
    
    Args:
        email: 待验证的邮箱地址
        
    Returns:
        bool: 验证结果
    """
    pattern = r'^[a-zA-Z0-9._%+-]+@[a-zA-Z0-9.-]+\.[a-zA-Z]{2,}$'
    return bool(re.match(pattern, email))

def validate_password(password):
    """验证密码强度
    
    Args:
        password: 待验证的密码
        
    Returns:
        bool: 验证结果
    """
    # 密码至少8位，包含字母和数字
    if len(password) < 8:
        return False
        
    has_letter = False
    has_digit = False
    
    for char in password:
        if char.isalpha():
            has_letter = True
        elif char.isdigit():
            has_digit = True
            
        if has_letter and has_digit:
            return True
            
    return False

def validate_username(username):
    """验证用户名格式
    
    Args:
        username: 待验证的用户名
        
    Returns:
        bool: 验证结果
    """
    # 用户名长度4-20位，只能包含字母、数字和下划线
    pattern = r'^[a-zA-Z0-9_]{4,20}$'
    return bool(re.match(pattern, username)) 