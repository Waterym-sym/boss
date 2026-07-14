import pandas as pd
import numpy as np
from typing import Tuple, Dict, List
from sklearn.preprocessing import LabelEncoder, StandardScaler
import jieba
import logging

class FeatureEngineer:
    """特征工程类"""
    
    def __init__(self):
        """初始化特征工程器"""
        self.logger = logging.getLogger(__name__)
        self._setup_mappings()
        self.label_encoders = {}
        self.scaler = StandardScaler()
        
    def _setup_mappings(self):
        """设置特征映射"""
        # 城市等级映射
        self.city_tiers = {
            '北京': 1, '上海': 1, '广州': 1, '深圳': 1,
            '杭州': 2, '南京': 2, '武汉': 2, '成都': 2, '重庆': 2,
            '西安': 2, '苏州': 2, '天津': 2, '长沙': 2, '青岛': 2,
            '郑州': 3, '东莞': 3, '佛山': 3, '合肥': 3, '福州': 3
        }
        
        # 教育程度映射
        self.education_mapping = {
            '博士': 6,
            '硕士': 5,
            '本科': 4,
            '大专': 3,
            '高中': 2,
            '中专': 2,
            '初中及以下': 1,
            '其他': 1
        }
        
        # 公司规模标准化
        self.company_size_ranges = [
            (0, 20, 1),      # 微型企业
            (21, 100, 2),    # 小型企业
            (101, 500, 3),   # 中型企业
            (501, 2000, 4),  # 大型企业
            (2001, float('inf'), 5)  # 超大型企业
        ]
        
    def transform(self, df: pd.DataFrame) -> pd.DataFrame:
        """转换特征"""
        df = df.copy()
        
        # 1. 处理城市特征
        df['city_tier'] = df['city'].map(self.city_tiers).fillna(3)
        
        # 2. 处理教育程度
        df['education_level'] = df['education_level'].clip(1, 6)
        
        # 3. 标准化工作年限
        df['work_years'] = df['work_years'].clip(0, 30)
        df['work_years_squared'] = df['work_years'] ** 2
        
        # 4. 处理公司规模
        df['company_size'] = self._normalize_company_size(df['company_size'])
        
        # 5. 类别特征编码
        categorical_features = ['company_type', 'industry']
        for feature in categorical_features:
            if feature not in self.label_encoders:
                self.label_encoders[feature] = LabelEncoder()
                df[feature] = self.label_encoders[feature].fit_transform(df[feature].fillna('其他'))
            else:
                df[feature] = self.label_encoders[feature].transform(df[feature].fillna('其他'))
        
        # 6. 添加地区特征
        df['is_capital'] = df['city'].isin(['北京', '上海', '广州', '深圳', '杭州', '南京', '成都', '武汉']).astype(int)
        
        # 7. 处理异常值
        numeric_features = ['work_years', 'company_size', 'education_level']
        for feature in numeric_features:
            df[feature] = self._handle_outliers(df[feature])
        
        # 8. 特征缩放
        numeric_features = ['work_years', 'work_years_squared', 'company_size', 'education_level']
        df[numeric_features] = self.scaler.fit_transform(df[numeric_features])
        
        return df
    
    def _normalize_company_size(self, series: pd.Series) -> pd.Series:
        """标准化公司规模"""
        def map_size(size):
            if pd.isna(size):
                return 3  # 默认为中型企业
            for min_size, max_size, category in self.company_size_ranges:
                if min_size <= size <= max_size:
                    return category
            return 5  # 超出范围归为超大型企业
        
        return series.apply(map_size)
    
    def _handle_outliers(self, series: pd.Series, method='iqr') -> pd.Series:
        """处理异常值
        
        Args:
            series: 数据序列
            method: 处理方法，'iqr' 或 'zscore'
        
        Returns:
            处理后的数据序列
        """
        if method == 'iqr':
            Q1 = series.quantile(0.25)
            Q3 = series.quantile(0.75)
            IQR = Q3 - Q1
            lower_bound = Q1 - 1.5 * IQR
            upper_bound = Q3 + 1.5 * IQR
            return series.clip(lower_bound, upper_bound)
        elif method == 'zscore':
            z_scores = (series - series.mean()) / series.std()
            return series.mask(abs(z_scores) > 3, series.median())
        return series
    
    def extract_job_features(self, title: str) -> Dict[str, int]:
        """从职位名称中提取特征"""
        # 分词
        words = jieba.lcut(title)
        
        # 提取关键特征
        features = {
            'is_senior': 1 if any(w in title for w in ['高级', '资深', 'senior']) else 0,
            'is_manager': 1 if any(w in title for w in ['经理', '主管', 'manager', '总监']) else 0,
            'is_intern': 1 if any(w in title for w in ['实习', 'intern']) else 0,
            'requires_algorithm': 1 if any(w in title for w in ['算法', '深度学习', '机器学习']) else 0,
            'requires_frontend': 1 if any(w in title for w in ['前端', 'web', 'frontend', 'js']) else 0,
            'requires_backend': 1 if any(w in title for w in ['后端', 'backend', 'java', 'python']) else 0
        }
        
        return features 