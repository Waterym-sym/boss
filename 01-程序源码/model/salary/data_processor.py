# 数据处理器
import pandas as pd
import numpy as np
from sklearn.preprocessing import StandardScaler, LabelEncoder
from sklearn.feature_extraction.text import TfidfVectorizer
import jieba
import logging
from datetime import datetime

# 配置日志
logging.basicConfig(
    level=logging.INFO,
    format='%(asctime)s - %(levelname)s - %(message)s',
    filename=f'logs/salary_processor_{datetime.now().strftime("%Y%m%d_%H%M%S")}.log'
)
logger = logging.getLogger(__name__)

class SalaryDataProcessor:
    def __init__(self):
        """初始化数据处理器"""
        self.scaler = StandardScaler()
        self.label_encoders = {}
        self.tfidf = TfidfVectorizer(max_features=50)
        
    def load_data(self, db_connection):
        """从数据库加载数据"""
        try:
            query = """
                SELECT 
                    job_title,
                    city,
                    district,
                    min_salary,
                    max_salary,
                    avg_salary,
                    work_years,
                    education_level,
                    company_size,
                    company_type,
                    industry,
                    keywords
                FROM cleaned_jobs
                WHERE min_salary > 0 AND max_salary > 0
            """
            self.df = pd.read_sql(query, db_connection)
            logger.info(f"成功加载{len(self.df)}条数据")
            return True
        except Exception as e:
            logger.error(f"数据加载失败: {str(e)}")
            return False
    
    def preprocess_features(self):
        """特征预处理"""
        try:
            # 1. 薪资特征处理
            self.df['salary_range'] = self.df['max_salary'] - self.df['min_salary']
            self.df['salary_std'] = self.scaler.fit_transform(self.df[['avg_salary']])
            
            # 2. 工作年限分箱
            self.df['experience_bin'] = pd.cut(
                self.df['work_years'],
                bins=[-np.inf, 1, 3, 5, 10, np.inf],
                labels=[0, 1, 2, 3, 4]
            )
            
            # 3. 城市分级
            tier_1 = ['北京', '上海', '广州', '深圳']
            tier_2 = ['杭州', '南京', '武汉', '成都', '重庆', '苏州']
            self.df['city_tier'] = self.df['city'].apply(
                lambda x: 1 if x in tier_1 else (2 if x in tier_2 else 3)
            )
            
            # 4. 类别特征编码
            categorical_features = ['company_type', 'industry']
            for feature in categorical_features:
                le = LabelEncoder()
                self.df[f'{feature}_encoded'] = le.fit_transform(self.df[feature].fillna('未知'))
                self.label_encoders[feature] = le
            
            # 5. 关键词处理
            self.process_keywords()
            
            logger.info("特征预处理完成")
            return True
        except Exception as e:
            logger.error(f"特征预处理失败: {str(e)}")
            return False
    
    def process_keywords(self):
        """处理岗位关键词"""
        try:
            # 分词处理
            self.df['keywords_processed'] = self.df['keywords'].fillna('').apply(
                lambda x: ' '.join(jieba.cut(x))
            )
            
            # TF-IDF特征
            keywords_tfidf = self.tfidf.fit_transform(self.df['keywords_processed'])
            tfidf_df = pd.DataFrame(
                keywords_tfidf.toarray(),
                columns=[f'keyword_tfidf_{i}' for i in range(keywords_tfidf.shape[1])]
            )
            
            # 合并特征
            self.df = pd.concat([self.df, tfidf_df], axis=1)
            logger.info("关键词处理完成")
            return True
        except Exception as e:
            logger.error(f"关键词处理失败: {str(e)}")
            return False
    
    def get_feature_matrix(self):
        """获取特征矩阵"""
        try:
            # 选择用于训练的特征
            feature_columns = [
                'salary_std',
                'salary_range',
                'experience_bin',
                'city_tier',
                'education_level',
                'company_size',
                'company_type_encoded',
                'industry_encoded'
            ]
            
            # 添加TF-IDF特征
            feature_columns.extend([col for col in self.df.columns if 'keyword_tfidf_' in col])
            
            X = self.df[feature_columns]
            y = self.df['avg_salary']
            
            logger.info(f"特征矩阵大小: {X.shape}")
            return X, y
        except Exception as e:
            logger.error(f"特征矩阵生成失败: {str(e)}")
            return None, None
    
    def save_preprocessed_data(self, output_path):
        """保存预处理后的数据"""
        try:
            self.df.to_csv(output_path, index=False)
            logger.info(f"预处理后的数据已保存到: {output_path}")
            return True
        except Exception as e:
            logger.error(f"数据保存失败: {str(e)}")
            return False 