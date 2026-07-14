# 工作职位模型
from app import db
from datetime import datetime

class Job(db.Model):
    """工作职位模型"""
    __tablename__ = 'jobs'
    
    id = db.Column(db.Integer, primary_key=True)
    title = db.Column(db.String(100), nullable=False)
    company_name = db.Column(db.String(100), nullable=False)
    salary_min = db.Column(db.Integer)
    salary_max = db.Column(db.Integer)
    location = db.Column(db.String(50))
    experience = db.Column(db.String(50))
    education = db.Column(db.String(50))
    description = db.Column(db.Text)
    requirements = db.Column(db.Text)
    benefits = db.Column(db.Text)
    tags = db.Column(db.String(200))
    source = db.Column(db.String(50))
    url = db.Column(db.String(500))
    created_at = db.Column(db.DateTime, default=datetime.utcnow)
    updated_at = db.Column(db.DateTime, default=datetime.utcnow, onupdate=datetime.utcnow)
    
    def __repr__(self):
        return f'<Job {self.title} at {self.company_name}>'
        
    def to_dict(self):
        """转换为字典格式"""
        return {
            'id': self.id,
            'title': self.title,
            'company_name': self.company_name,
            'salary_min': self.salary_min,
            'salary_max': self.salary_max,
            'location': self.location,
            'experience': self.experience,
            'education': self.education,
            'description': self.description,
            'requirements': self.requirements,
            'benefits': self.benefits,
            'tags': self.tags.split(',') if self.tags else [],
            'source': self.source,
            'url': self.url,
            'created_at': self.created_at.isoformat(),
            'updated_at': self.updated_at.isoformat()
        } 