"""
数据库模型定义
"""
from datetime import datetime
from werkzeug.security import generate_password_hash, check_password_hash
from flask_login import UserMixin
from extensions import db  # 修改导入路径

class User(UserMixin, db.Model):
    """用户模型类"""
    __tablename__ = 'users'
    
    id = db.Column(db.Integer, primary_key=True)
    username = db.Column(db.String(80), unique=True, nullable=False)
    email = db.Column(db.String(120), unique=True, nullable=False)
    password_hash = db.Column(db.String(128))
    role = db.Column(db.String(20), default='user')
    company = db.Column(db.String(200))
    position = db.Column(db.String(200))
    is_active = db.Column(db.Boolean, default=True)
    created_at = db.Column(db.DateTime, default=datetime.utcnow)
    last_login = db.Column(db.DateTime)
    profile_image = db.Column(db.String(200))
    phone = db.Column(db.String(20))

    def get_id(self):
        """返回用户ID"""
        return str(self.id)

    @property
    def is_authenticated(self):
        """用户是否已认证"""
        return True

    @property
    def is_anonymous(self):
        """是否是匿名用户"""
        return False

    def has_role(self, role):
        """检查用户是否具有指定角色"""
        return self.role == role

    def set_password(self, password):
        """设置密码"""
        self.password_hash = generate_password_hash(password)
    
    def check_password(self, password):
        """验证密码"""
        return check_password_hash(self.password_hash, password)
    
    def __repr__(self):
        return f'<User {self.username}>'

class Job(db.Model):
    """职位模型"""
    __tablename__ = 'jobs'
    
    id = db.Column(db.Integer, primary_key=True)
    title = db.Column(db.String(200), nullable=False)
    company = db.Column(db.String(200), nullable=False)
    location = db.Column(db.String(200))
    salary_min = db.Column(db.Integer)
    salary_max = db.Column(db.Integer)
    experience = db.Column(db.String(50))
    education = db.Column(db.String(50))
    job_nature = db.Column(db.String(50))  # 全职、兼职等
    description = db.Column(db.Text)
    requirement = db.Column(db.Text)
    tags = db.Column(db.String(500))  # 技能标签，逗号分隔
    source = db.Column(db.String(50))  # 数据来源
    url = db.Column(db.String(500))  # 原始链接
    status = db.Column(db.String(20), default='active')  # active或inactive
    created_at = db.Column(db.DateTime, default=datetime.utcnow)
    updated_at = db.Column(db.DateTime, default=datetime.utcnow, onupdate=datetime.utcnow)
    
    def to_dict(self):
        """转换为字典"""
        return {
            'id': self.id,
            'title': self.title,
            'company': self.company,
            'location': self.location,
            'salary_min': self.salary_min,
            'salary_max': self.salary_max,
            'experience': self.experience,
            'education': self.education,
            'job_nature': self.job_nature,
            'description': self.description,
            'requirement': self.requirement,
            'tags': self.tags.split(',') if self.tags else [],
            'source': self.source,
            'url': self.url,
            'status': self.status,
            'created_at': self.created_at.strftime('%Y-%m-%d %H:%M:%S'),
            'updated_at': self.updated_at.strftime('%Y-%m-%d %H:%M:%S')
        }
    
    def __repr__(self):
        return f'<Job {self.title} at {self.company}>' 