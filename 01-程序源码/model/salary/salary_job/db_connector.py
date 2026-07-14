import pandas as pd
import logging
from typing import Optional, Tuple
import os
from datetime import datetime
from sqlalchemy import create_engine, text
from .db_config import get_db_config
from .data_validator import DataValidator

class DatabaseConnector:
    def __init__(self, config: dict = None, env: str = 'default'):
        """初始化数据库连接器"""
        self.setup_logging()
        self.config = config or get_db_config(env)
        self.engine = None
        self.validator = DataValidator()
        
    def setup_logging(self):
        """配置日志系统"""
        os.makedirs('logs', exist_ok=True)
        self.logger = logging.getLogger(__name__)
        handler = logging.FileHandler(
            f'logs/db_connector_{datetime.now().strftime("%Y%m%d_%H%M%S")}.log',
            encoding='utf-8'
        )
        handler.setFormatter(
            logging.Formatter('%(asctime)s - %(levelname)s - %(message)s')
        )
        self.logger.addHandler(handler)
        self.logger.setLevel(logging.INFO)
        
    def connect(self) -> bool:
        """建立数据库连接"""
        try:
            # 使用新的配置格式创建引擎
            self.engine = create_engine(
                self.config['url'],
                **self.config['engine_config']
            )
            
            # 测试连接
            with self.engine.connect() as conn:
                conn.execute(text("SELECT 1"))
            
            self.logger.info("数据库连接成功")
            return True
        except Exception as e:
            self.logger.error(f"数据库连接失败: {str(e)}")
            return False
            
    def disconnect(self):
        """关闭数据库连接"""
        if self.engine:
            try:
                self.engine.dispose()
                self.logger.info("数据库连接已关闭")
            except Exception as e:
                self.logger.error(f"关闭数据库连接失败: {str(e)}")
                
    def get_training_data(self) -> Optional[Tuple[pd.DataFrame, pd.Series]]:
        """获取训练数据"""
        try:
            if not self.engine:
                self.connect()
                
            query = text("""
            SELECT 
                job_title, city, district, education_level, 
                work_years, company_type, company_size, industry,
                company_name, min_salary, max_salary, avg_salary,
                keywords
            FROM cleaned_jobs
            WHERE avg_salary > 0  -- 确保薪资有效
            AND RAND() <= 0.8  -- 随机选择80%的数据作为训练集
            """)
            
            # 使用SQLAlchemy engine
            df = pd.read_sql(query, self.engine)
            
            # 预处理：确保数值列的类型正确
            numeric_columns = ['work_years', 'min_salary', 'max_salary', 'avg_salary', 
                             'education_level', 'company_size']
            for col in numeric_columns:
                df[col] = pd.to_numeric(df[col], errors='coerce')
            
            # 数据验证和清洗
            df, issues = self.validator.validate_and_clean(df)
            
            # 记录数据质量问题
            if any(issues.values()):
                self.logger.warning("数据质量问题:")
                for issue_type, problems in issues.items():
                    for problem in problems:
                        self.logger.warning(f"{problem}")
            
            # 分离特征和目标变量
            X = df.drop(['avg_salary', 'min_salary', 'max_salary'], axis=1)
            y = df['avg_salary']
            
            self.logger.info(f"成功获取训练数据: {len(df)} 条记录")
            return X, y
            
        except Exception as e:
            self.logger.error(f"获取训练数据失败: {str(e)}")
            return None
            
    def get_test_data(self) -> Optional[Tuple[pd.DataFrame, pd.Series]]:
        """获取测试数据"""
        try:
            if not self.engine:
                self.connect()
                
            query = text("""
            SELECT 
                job_title, city, district, education_level, 
                work_years, company_type, company_size, industry,
                company_name, min_salary, max_salary, avg_salary,
                keywords
            FROM cleaned_jobs
            WHERE avg_salary > 0  -- 确保薪资有效
            AND RAND() > 0.8  -- 使用剩余20%的数据作为测试集
            """)
            
            # 使用SQLAlchemy engine
            df = pd.read_sql(query, self.engine)
            
            # 预处理：确保数值列的类型正确
            numeric_columns = ['work_years', 'min_salary', 'max_salary', 'avg_salary', 
                             'education_level', 'company_size']
            for col in numeric_columns:
                df[col] = pd.to_numeric(df[col], errors='coerce')
            
            # 数据验证和清洗
            df, issues = self.validator.validate_and_clean(df)
            
            # 记录数据质量问题
            if any(issues.values()):
                self.logger.warning("数据质量问题:")
                for issue_type, problems in issues.items():
                    for problem in problems:
                        self.logger.warning(f"{problem}")
            
            # 分离特征和目标变量
            X = df.drop(['avg_salary', 'min_salary', 'max_salary'], axis=1)
            y = df['avg_salary']
            
            self.logger.info(f"成功获取测试数据: {len(df)} 条记录")
            return X, y
            
        except Exception as e:
            self.logger.error(f"获取测试数据失败: {str(e)}")
            return None
            
    def save_predictions(self, job_ids: list, predictions: list) -> bool:
        """保存预测结果"""
        try:
            if not self.engine:
                self.connect()
                
            # 更新预测结果
            with self.engine.connect() as conn:
                for job_id, pred in zip(job_ids, predictions):
                    update_query = text("""
                    UPDATE cleaned_jobs 
                    SET predicted_salary = :pred 
                    WHERE id = :job_id
                    """)
                    conn.execute(update_query, {"pred": float(pred), "job_id": job_id})
                conn.commit()
                
            self.logger.info(f"成功保存 {len(predictions)} 条预测结果")
            return True
            
        except Exception as e:
            self.logger.error(f"保存预测结果失败: {str(e)}")
            return False 