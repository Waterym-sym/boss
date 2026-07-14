import pandas as pd
import numpy as np
from sklearn.preprocessing import LabelEncoder, StandardScaler
from sklearn.compose import ColumnTransformer
import logging
import os
from datetime import datetime
from typing import Tuple, Dict, Optional, List, Any
import jieba
from scipy import stats
from model.salary.feature_optimizer import FeatureOptimizer
import sys
import locale

class DataPreprocessor:
    def __init__(self):
        """初始化数据预处理器"""
        self.setup_logging()
        self.label_encoders = {}
        self.scaler = StandardScaler()
        self.feature_optimizer = FeatureOptimizer()
        self.categorical_columns = [
            'job_title', 'city', 'district', 'company_type', 
            'industry', 'company_name', 'keywords'
        ]
        self.numeric_columns = [
            'work_years', 'education_level', 'company_size'
        ]
        self._setup_mappings()
        # 设置locale为UTF-8
        try:
            locale.setlocale(locale.LC_ALL, 'en_US.UTF-8')
        except locale.Error:
            pass
        
    def setup_logging(self):
        """配置日志系统"""
        os.makedirs('logs', exist_ok=True)
        
        # 避免重复初始化日志
        if not self.logger_exists():
            self.logger = logging.getLogger(__name__)
            
            # 使用ASCII安全的文件名
            timestamp = datetime.now().strftime("%Y%m%d_%H%M%S")
            log_file = os.path.join('logs', f'data_preprocessor_{timestamp}.log')
            
            # 使用UTF-8编码处理日志
            formatter = logging.Formatter('%(asctime)s - %(levelname)s - %(message)s')
            handler = logging.FileHandler(log_file, encoding='utf-8', mode='w')
            handler.setFormatter(formatter)
            
            self.logger.addHandler(handler)
            self.logger.setLevel(logging.INFO)
            
    def logger_exists(self) -> bool:
        """检查logger是否已经存在"""
        return hasattr(self, 'logger') and bool(self.logger.handlers)

    def validate_numeric_values(self, X: pd.DataFrame) -> pd.DataFrame:
        """验证并修正数值列的数据"""
        X = X.copy()
        
        # 处理工作年限
        X.loc[:, 'work_years'] = pd.to_numeric(X['work_years'], errors='coerce')
        X.loc[:, 'work_years'] = X['work_years'].clip(0, 30)
        
        # 处理公司规模
        X.loc[:, 'company_size'] = pd.to_numeric(X['company_size'], errors='coerce')
        X.loc[:, 'company_size'] = X['company_size'].fillna(0)
        
        # 处理教育水平
        X.loc[:, 'education_level'] = pd.to_numeric(X['education_level'], errors='coerce')
        X.loc[:, 'education_level'] = X['education_level'].fillna(0)
        
        return X
        
    def encode_categorical_features(self, X: pd.DataFrame) -> pd.DataFrame:
        """编码分类特征"""
        X = X.copy()
        
        for col in self.categorical_columns:
            if col not in X.columns:
                continue
                
            # 确保数据类型为字符串
            X[col] = X[col].astype(str)
            
            # 对职位名称特殊处理
            if col == 'job_title':
                job_categories = X[col].apply(self._extract_job_category)
                if col not in self.label_encoders:
                    self.label_encoders[col] = LabelEncoder()
                    X[f'{col}_encoded'] = self.label_encoders[col].fit_transform(job_categories)
                else:
                    # 处理未知类别
                    known_categories = set(self.label_encoders[col].classes_)
                    job_categories = job_categories.map(lambda x: x if x in known_categories else '其他')
                    X[f'{col}_encoded'] = self.label_encoders[col].transform(job_categories)
            else:
                if col not in self.label_encoders:
                    self.label_encoders[col] = LabelEncoder()
                    X[f'{col}_encoded'] = self.label_encoders[col].fit_transform(X[col])
                else:
                    # 处理未知类别
                    known_categories = set(self.label_encoders[col].classes_)
                    X[col] = X[col].map(lambda x: x if x in known_categories else '其他')
                    X[f'{col}_encoded'] = self.label_encoders[col].transform(X[col])
                    
        return X
        
    def scale_numeric_features(self, X: pd.DataFrame) -> pd.DataFrame:
        """标准化数值特征"""
        X = X.copy()
        numeric_features = [col for col in self.numeric_columns if col in X.columns]
        
        if numeric_features:
            X[numeric_features] = self.scaler.fit_transform(X[numeric_features])
            
        return X
        
    def _setup_mappings(self):
        """设置特征映射"""
        # 城市等级映射
        self.city_tiers = {
            '北京': 1, '上海': 1, '广州': 1, '深圳': 1,
            '杭州': 2, '南京': 2, '武汉': 2, '成都': 2, '重庆': 2,
            '西安': 2, '苏州': 2, '天津': 2, '长沙': 2, '青岛': 2,
            '郑州': 3, '东莞': 3, '佛山': 3, '合肥': 3, '福州': 3,
            '异地招聘': 3  # 添加异地招聘类别
        }
        
        # 职位类别映射
        self.job_categories = {
            '运维': ['运维工程师', '运维', '运维开发'],
            '开发': ['开发工程师', '软件开发', '前端开发', '后端开发'],
            '网络': ['网络工程师', '网络管理', '网络安全'],
            '实施': ['实施工程师', '实施顾问', '项目实施'],
            '技术支持': ['技术支持工程师', '技术支持', '售前技术支持'],
            '系统': ['系统工程师', '系统管理员', '系统架构师'],
            '运营': ['新媒体运营', '运营', '产品运营'],
            '维护': ['维护工程师', '系统维护工程师', '设备维护']
        }
        
    def _extract_job_category(self, job_title):
        """提取职位类别"""
        for category, keywords in self.job_categories.items():
            for keyword in keywords:
                if keyword in job_title:
                    return category
        return '其他'
        
    def fit_transform(self, X: pd.DataFrame) -> np.ndarray:
        """拟合并转换数据"""
        try:
            self.logger.info("开始数据预处理...")
            X = X.copy()
            
            # 1. 处理缺失值
            self._handle_missing_values(X)
            
            # 2. 验证并修正数值
            X = self.validate_numeric_values(X)
            
            # 3. 编码分类特征
            X = self.encode_categorical_features(X)
            
            # 4. 标准化数值特征
            X = self.scale_numeric_features(X)
            
            # 5. 提取最终特征
            feature_cols = ([f'{col}_encoded' for col in self.categorical_columns if f'{col}_encoded' in X.columns] + 
                          self.numeric_columns)
            
            self.logger.info("数据预处理完成")
            return X[feature_cols].values
            
        except Exception as e:
            self.logger.error(f"数据预处理失败: {str(e)}")
            raise
            
    def transform(self, X: pd.DataFrame) -> np.ndarray:
        """转换数据"""
        try:
            X = X.copy()
            
            # 1. 处理缺失值
            self._handle_missing_values(X)
            
            # 2. 验证并修正数值
            X = self.validate_numeric_values(X)
            
            # 3. 编码分类特征
            X = self.encode_categorical_features(X)
            
            # 4. 标准化数值特征
            X = self.scale_numeric_features(X)
            
            # 5. 提取最终特征
            feature_cols = ([f'{col}_encoded' for col in self.categorical_columns if f'{col}_encoded' in X.columns] + 
                          self.numeric_columns)
            
            return X[feature_cols].values
            
        except Exception as e:
            self.logger.error(f"数据转换失败: {str(e)}")
            raise
            
    def _handle_missing_values(self, X: pd.DataFrame) -> None:
        """处理缺失值"""
        # 记录缺失值情况
        missing = X.isnull().sum()
        if missing.any():
            self.logger.warning("缺失值统计:")
            for col in missing[missing > 0].index:
                self.logger.warning(f"{col}: {missing[col]}个缺失值")
        
        # 填充缺失值 - 使用新的方式替代inplace
        X.loc[:, 'work_years'] = X['work_years'].fillna(0)
        X.loc[:, 'education_level'] = X['education_level'].fillna(0)  # 0表示未知
        X.loc[:, 'company_size'] = X['company_size'].fillna(0)  # 0表示未知
        X.loc[:, 'company_type'] = X['company_type'].fillna('其他')
        X.loc[:, 'industry'] = X['industry'].fillna('其他')
        X.loc[:, 'city'] = X['city'].fillna('其他')
        X.loc[:, 'district'] = X['district'].fillna('其他')
        X.loc[:, 'company_name'] = X['company_name'].fillna('未知')
        X.loc[:, 'keywords'] = X['keywords'].fillna('')
        
    def _handle_outliers(self, X: pd.DataFrame) -> None:
        """处理异常值"""
        # 处理工作年限异常值
        X['work_years'] = X['work_years'].clip(0, 30)
        
        # 处理其他数值特征的异常值
        for col in self.numeric_columns:
            if col in X.columns:
                Q1 = X[col].quantile(0.25)
                Q3 = X[col].quantile(0.75)
                IQR = Q3 - Q1
                lower_bound = Q1 - 1.5 * IQR
                upper_bound = Q3 + 1.5 * IQR
                X[col] = X[col].clip(lower_bound, upper_bound)
                
    def _transform_features(self, X: pd.DataFrame, fit: bool = False) -> np.ndarray:
        """转换特征"""
        transformed_features = []
        
        # 1. 处理分类特征
        for col in self.categorical_columns:
            if col not in X.columns:
                continue
                
            if col == 'job_title':
                # 对职位名称进行分类
                job_categories = X[col].apply(self._extract_job_category)
                if fit:
                    self.label_encoders[col] = LabelEncoder()
                    encoded = self.label_encoders[col].fit_transform(job_categories)
                else:
                    encoded = self.label_encoders[col].transform(job_categories)
            else:
                if fit:
                    self.label_encoders[col] = LabelEncoder()
                    encoded = self.label_encoders[col].fit_transform(X[col])
                else:
                    # 处理未知类别
                    known_categories = set(self.label_encoders[col].classes_)
                    X[col] = X[col].map(lambda x: x if x in known_categories else '其他')
                    encoded = self.label_encoders[col].transform(X[col])
            
            transformed_features.append(encoded.reshape(-1, 1))
            
        # 2. 处理数值特征
        numeric_features = []
        for col in self.numeric_columns:
            if col not in X.columns:
                continue
            numeric_features.append(X[col])
            
        if numeric_features:
            numeric_data = np.column_stack(numeric_features)
            if fit:
                numeric_scaled = self.scaler.fit_transform(numeric_data)
            else:
                numeric_scaled = self.scaler.transform(numeric_data)
            transformed_features.append(numeric_scaled)
            
        # 3. 添加城市等级特征
        city_tier = X['city'].map(lambda x: self.city_tiers.get(x, 3))  # 默认为三线城市
        transformed_features.append(city_tier.values.reshape(-1, 1))
        
        # 4. 添加关键词特征
        if 'keywords' in X.columns:
            # 使用jieba分词提取关键词
            def extract_keywords(text):
                if pd.isna(text):
                    return ''
                words = jieba.cut(text)
                return ' '.join(words)
                
            keywords = X['keywords'].apply(extract_keywords)
            if fit:
                self.label_encoders['keywords'] = LabelEncoder()
                encoded = self.label_encoders['keywords'].fit_transform(keywords)
            else:
                encoded = self.label_encoders['keywords'].transform(keywords)
            transformed_features.append(encoded.reshape(-1, 1))
        
        # 合并所有特征
        return np.hstack(transformed_features)
        
    def get_feature_names(self) -> List[str]:
        """获取特征名称"""
        feature_names = []
        
        # 分类特征名称
        for col in self.categorical_columns:
            if col in self.label_encoders:
                if col == 'job_title':
                    feature_names.append('job_category')
                else:
                    feature_names.append(f"{col}_encoded")
                
        # 数值特征名称
        feature_names.extend([f"{col}_scaled" for col in self.numeric_columns])
        
        # 其他特征名称
        feature_names.append('city_tier')
        if 'keywords' in self.label_encoders:
            feature_names.append('keywords_encoded')
        
        return feature_names

    def _encode_categorical_features(self, X: pd.DataFrame, fit: bool = False) -> pd.DataFrame:
        """编码分类特征"""
        X_encoded = X.copy()
        
        for column in self.categorical_columns:
            if column in X.columns:
                if fit:
                    self.label_encoders[column] = LabelEncoder()
                    X_encoded[f"{column}_encoded"] = self.label_encoders[column].fit_transform(X[column])
                else:
                    # 处理未知类别
                    unique_values = set(X[column])
                    known_values = set(self.label_encoders[column].classes_)
                    unknown_values = unique_values - known_values
                    
                    if unknown_values:
                        self.logger.warning(f"列 {column} 发现未知类别: {unknown_values}")
                        # 将未知类别替换为最常见的类别
                        X_temp = X[column].copy()
                        for unknown in unknown_values:
                            X_temp[X_temp == unknown] = self.label_encoders[column].classes_[0]
                        X_encoded[f"{column}_encoded"] = self.label_encoders[column].transform(X_temp)
                    else:
                        X_encoded[f"{column}_encoded"] = self.label_encoders[column].transform(X[column])
                        
        return X_encoded
        
    def _scale_numeric_features(self, X: pd.DataFrame, fit: bool = False) -> pd.DataFrame:
        """标准化数值特征"""
        X_scaled = X.copy()
        
        numeric_features = [col for col in self.numeric_columns if col in X.columns]
        if numeric_features:
            if fit:
                X_scaled[numeric_features] = self.scaler.fit_transform(X[numeric_features])
            else:
                X_scaled[numeric_features] = self.scaler.transform(X[numeric_features])
                
        return X_scaled
        
    def _engineer_features(self, X: pd.DataFrame) -> pd.DataFrame:
        """特征工程"""
        try:
            # 创建多项式特征
            X_poly = self.feature_optimizer.create_polynomial_features(X, degree=2)
            
            # 创建特征交互
            X_interact = self.feature_optimizer.create_feature_interactions(X_poly)
            
            # 创建统计特征
            X_stats = self.feature_optimizer.create_statistical_features(X_interact)
            
            # 移除高相关性特征
            X_final = self.feature_optimizer.remove_highly_correlated_features(X_stats)
            
            return X_final
            
        except Exception as e:
            self.logger.error(f"特征工程失败: {str(e)}")
            return X 