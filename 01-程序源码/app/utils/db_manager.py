# 数据库管理
import sqlite3
import pandas as pd
import json
from pathlib import Path

class DBManager:
    def __init__(self, db_path='data/jobs.db'):
        self.db_path = db_path
        self._init_db()
    
    def _init_db(self):
        """初始化数据库，创建必要的表"""
        conn = sqlite3.connect(self.db_path)
        cursor = conn.cursor()
        
        # 创建职位表
        cursor.execute('''
        CREATE TABLE IF NOT EXISTS jobs (
            id INTEGER PRIMARY KEY AUTOINCREMENT,
            job_title TEXT,
            company_name TEXT,
            city TEXT,
            salary REAL,
            education_requirement TEXT,
            job_description TEXT,
            url TEXT,
            created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
        )
        ''')
        
        conn.commit()
        conn.close()
    
    def import_from_csv(self, csv_path):
        """从CSV文件导入数据"""
        try:
            # 读取CSV文件
            df = pd.read_csv(csv_path)
            
            # 连接数据库
            conn = sqlite3.connect(self.db_path)
            
            # 将DataFrame数据导入到数据库
            df.to_sql('jobs', conn, if_exists='replace', index=False)
            
            conn.close()
            print(f"成功导入 {len(df)} 条数据到数据库")
            return True
            
        except Exception as e:
            print(f"导入数据时出错: {str(e)}")
            return False
    
    def import_from_json(self, json_path):
        """从JSON文件导入数据"""
        try:
            # 读取JSON文件
            with open(json_path, 'r', encoding='utf-8') as f:
                jobs_data = json.load(f)
            
            # 连接数据库
            conn = sqlite3.connect(self.db_path)
            cursor = conn.cursor()
            
            # 准备插入语句
            insert_sql = '''
            INSERT INTO jobs (job_title, company_name, city, salary, education_requirement, job_description, url)
            VALUES (?, ?, ?, ?, ?, ?, ?)
            '''
            
            # 准备数据
            job_records = []
            for job in jobs_data:
                job_records.append((
                    job.get('job_title', ''),
                    job.get('company_name', ''),
                    job.get('city', ''),
                    job.get('salary', 0),
                    job.get('education_requirement', ''),
                    str(job.get('job_description', [])),
                    job.get('url', '')
                ))
            
            # 批量插入数据
            cursor.executemany(insert_sql, job_records)
            
            # 提交事务
            conn.commit()
            conn.close()
            
            print(f"成功导入 {len(job_records)} 条数据到数据库")
            return True
            
        except Exception as e:
            print(f"导入数据时出错: {str(e)}")
            return False
    
    def query_jobs(self, conditions=None, limit=10):
        """查询职位数据"""
        conn = sqlite3.connect(self.db_path)
        cursor = conn.cursor()
        
        query = "SELECT * FROM jobs"
        if conditions:
            query += f" WHERE {conditions}"
        query += f" LIMIT {limit}"
        
        cursor.execute(query)
        results = cursor.fetchall()
        
        conn.close()
        return results 