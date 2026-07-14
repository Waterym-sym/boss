# 增强版数据处理器
import pandas as pd
import numpy as np
from sklearn.preprocessing import StandardScaler, LabelEncoder, RobustScaler
from sklearn.feature_extraction.text import TfidfVectorizer
from sklearn.impute import KNNImputer
import jieba
import logging
from datetime import datetime
import re
from scipy import stats
import os
from sqlalchemy import create_engine

class EnhancedSalaryDataProcessor:
    def __init__(self):
        """初始化增强版数据处理器"""
        self.scalers = {
            'standard': StandardScaler(),
            'robust': RobustScaler()
        }
        self.label_encoders = {}
        self.tfidf = TfidfVectorizer(
            max_features=100,
            ngram_range=(1, 2),  # 添加二元组特征
            min_df=5  # 最小文档频率
        )
        self.imputer = KNNImputer(n_neighbors=5)
        self.setup_logging()
        
    def setup_logging(self):
        """配置日志"""
        os.makedirs('logs', exist_ok=True)
        self.logger = logging.getLogger(__name__)
        handler = logging.FileHandler(
            f'logs/enhanced_processor_{datetime.now().strftime("%Y%m%d_%H%M%S")}.log',
            encoding='utf-8'
        )
        handler.setFormatter(
            logging.Formatter('%(asctime)s - %(levelname)s - %(message)s')
        )
        self.logger.addHandler(handler)
        self.logger.setLevel(logging.INFO)

    def load_data(self, db_connection):
        """增强的数据加载功能"""
        try:
            # 如果传入的是字符串，则创建SQLAlchemy引擎
            if isinstance(db_connection, str):
                engine = create_engine(db_connection)
            else:
                engine = db_connection
                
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
            self.df = pd.read_sql(query, engine)
            self.logger.info(f"成功加载{len(self.df)}条数据")
            
            # 数据质量检查
            self._check_data_quality()
            return True
        except Exception as e:
            self.logger.error(f"数据加载失败: {str(e)}")
            return False

    def _check_data_quality(self):
        """数据质量检查"""
        # 检查异常值
        numeric_cols = ['min_salary', 'max_salary', 'avg_salary', 'work_years']
        for col in numeric_cols:
            z_scores = np.abs(stats.zscore(self.df[col]))
            outliers = (z_scores > 3).sum()
            self.logger.info(f"{col} 异常值数量: {outliers}")

        # 检查缺失值
        missing = self.df.isnull().sum()
        self.logger.info("\n缺失值统计:\n" + str(missing))

    def _handle_outliers(self, column, method='iqr'):
        """处理异常值"""
        if method == 'iqr':
            Q1 = self.df[column].quantile(0.25)
            Q3 = self.df[column].quantile(0.75)
            IQR = Q3 - Q1
            lower_bound = Q1 - 1.5 * IQR
            upper_bound = Q3 + 1.5 * IQR
            self.df[column] = self.df[column].clip(lower_bound, upper_bound)
        elif method == 'zscore':
            z_scores = np.abs(stats.zscore(self.df[column]))
            self.df[column] = self.df[column].mask(z_scores > 3, self.df[column].median())

    def _create_salary_features(self):
        """创建高级薪资特征"""
        # 基本薪资统计
        self.df['salary_range'] = self.df['max_salary'] - self.df['min_salary']
        self.df['salary_ratio'] = self.df['max_salary'] / self.df['min_salary']
        
        # 薪资标准化
        salary_cols = ['min_salary', 'max_salary', 'avg_salary', 'salary_range']
        for col in salary_cols:
            # 使用RobustScaler处理薪资
            self.df[f'{col}_scaled'] = self.scalers['robust'].fit_transform(
                self.df[[col]]
            )

    def _create_experience_features(self):
        """创建工作经验特征"""
        # 经验年限分箱（更细致的划分）
        self.df['experience_bin'] = pd.cut(
            self.df['work_years'],
            bins=[-np.inf, 1, 2, 3, 5, 7, 10, np.inf],
            labels=['应届', '初级', '中级', '中高级', '高级', '专家', '资深']
        )
        
        # 对经验分箱进行编码
        le = LabelEncoder()
        self.df['experience_bin_encoded'] = le.fit_transform(self.df['experience_bin'])
        self.label_encoders['experience_bin'] = le
        
        # 经验要求与薪资比例
        self.df['salary_per_year_exp'] = self.df['avg_salary'] / (self.df['work_years'] + 1)

    def _create_education_features(self):
        """创建教育程度特征"""
        # 教育程度编码
        le = LabelEncoder()
        self.df['education_level_encoded'] = le.fit_transform(self.df['education_level'])
        self.label_encoders['education_level'] = le

    def _create_location_features(self):
        """创建地理位置特征"""
        # 城市分级（更详细的划分）
        city_tiers = {
            '一线': ['北京', '上海', '广州', '深圳'],
            '新一线': ['杭州', '南京', '武汉', '成都', '重庆', '西安', '苏州', '天津'],
            '二线': ['长沙', '青岛', '济南', '大连', '宁波', '厦门', '福州', '合肥'],
            '三线': []  # 可以继续添加
        }
        
        def get_city_tier(city):
            for tier, cities in city_tiers.items():
                if city in cities:
                    return tier
            return '其他'
            
        self.df['city_level'] = self.df['city'].apply(get_city_tier)
        
        # 区域特征
        self.df['is_capital'] = self.df['city'].isin(['北京', '上海', '广州', '深圳'])
        
        # 地区编码
        le = LabelEncoder()
        self.df['district_encoded'] = le.fit_transform(self.df['district'].fillna('未知'))
        self.label_encoders['district'] = le

    def _create_company_features(self):
        """创建公司特征"""
        # 公司规模数值化
        def extract_company_size(size_str):
            if pd.isna(size_str):
                return 100
            matches = re.findall(r'\d+', str(size_str))
            if matches:
                return float(matches[0])
            return 100
            
        self.df['company_size_num'] = self.df['company_size'].apply(extract_company_size)
        self.df['company_size_log'] = np.log1p(self.df['company_size_num'])
        
        # 公司类型和行业编码
        categorical_features = ['company_type', 'industry']
        for feature in categorical_features:
            le = LabelEncoder()
            self.df[f'{feature}_encoded'] = le.fit_transform(
                self.df[feature].fillna('未知')
            )
            self.label_encoders[feature] = le

    def _create_text_features(self):
        """创建文本特征"""
        # 关键词TF-IDF特征
        self.df['keywords_processed'] = self.df['keywords'].fillna('').apply(
            lambda x: ' '.join(jieba.cut(str(x)))
        )
        keywords_tfidf = self.tfidf.fit_transform(self.df['keywords_processed'])
        
        # 将TF-IDF特征转换为DataFrame
        tfidf_df = pd.DataFrame(
            keywords_tfidf.toarray(),
            columns=[f'tfidf_{i}' for i in range(keywords_tfidf.shape[1])]
        )
        
        # 合并TF-IDF特征到主DataFrame
        self.df = pd.concat([self.df, tfidf_df], axis=1)
        
        # 添加关键词数量特征
        self.df['keyword_count'] = self.df['keywords'].fillna('').apply(
            lambda x: len(str(x).split(',')) if ',' in str(x) else len(str(x).split())
        )
        
        # 提取常见技能关键词
        common_skills = ['python', 'java', 'c++', 'sql', 'linux', 'git', 
                        'docker', 'kubernetes', 'ai', 'machine learning',
                        '算法', '开发', '架构', '设计', '测试', '运维',
                        '前端', '后端', '全栈', '数据库']
                        
        def extract_skills(text):
            text = text.lower()
            return sum(1 for skill in common_skills if skill in text)
            
        self.df['skill_count'] = self.df['keywords'].fillna('').apply(extract_skills)

    def preprocess_features(self):
        """增强的特征预处理"""
        try:
            # 1. 异常值处理
            salary_cols = ['min_salary', 'max_salary', 'avg_salary']
            for col in salary_cols:
                self._handle_outliers(col, method='iqr')

            # 2. 高级薪资特征
            self._create_salary_features()
            
            # 3. 工作经验特征
            self._create_experience_features()
            
            # 4. 教育程度特征
            self._create_education_features()
            
            # 5. 地理位置特征
            self._create_location_features()
            
            # 6. 公司特征
            self._create_company_features()
            
            # 7. 文本特征
            self._create_text_features()
            
            self.logger.info("特征预处理完成")
            return True
        except Exception as e:
            self.logger.error(f"特征预处理失败: {str(e)}")
            return False

    def get_feature_matrix(self):
        """获取增强的特征矩阵"""
        try:
            # 基础特征
            base_features = [
                'salary_range_scaled',
                'experience_bin_encoded',  # 使用编码后的经验特征
                'education_level_encoded', # 使用编码后的教育程度特征
                'company_size_log',
                'company_type_encoded',
                'industry_encoded',
                'district_encoded',
                'salary_per_year_exp',
                'keyword_count'
            ]
            
            # 城市级别特征（独热编码）
            city_dummies = pd.get_dummies(self.df['city_level'], prefix='city')
            self.df = pd.concat([self.df, city_dummies], axis=1)
            city_features = city_dummies.columns.tolist()
            
            # TF-IDF特征
            tfidf_features = [col for col in self.df.columns if 'tfidf_' in col]
            
            # 组合所有特征
            feature_columns = base_features + city_features + tfidf_features
            
            X = self.df[feature_columns]
            y = self.df['avg_salary']
            
            # 处理缺失值
            X = pd.DataFrame(
                self.imputer.fit_transform(X),
                columns=X.columns
            )
            
            self.logger.info(f"特征矩阵大小: {X.shape}")
            self.logger.info(f"特征列表: {', '.join(feature_columns)}")
            return X, y
        except Exception as e:
            self.logger.error(f"特征矩阵生成失败: {str(e)}")
            return None, None

    def save_preprocessed_data(self, output_path):
        """保存预处理后的数据"""
        try:
            # 保存主要特征
            features_to_save = [
                'job_title', 'city', 'avg_salary', 'experience_bin',
                'city_level', 'company_size_log', 'keyword_count',
                'education_level', 'company_type', 'industry',
                'salary_range_scaled', 'salary_per_year_exp'
            ]
            
            # 确保所有要保存的特征都存在
            available_features = [f for f in features_to_save if f in self.df.columns]
            
            save_df = self.df[available_features].copy()
            
            # 添加预测结果
            if 'predicted_salary' in self.df.columns:
                save_df['predicted_salary'] = self.df['predicted_salary']
            
            # 保存数据
            save_df.to_csv(output_path, index=False, encoding='utf-8')
            
            # 保存特征信息
            feature_info = pd.DataFrame({
                'feature': available_features,
                'missing_rate': self.df[available_features].isnull().mean(),
                'unique_values': self.df[available_features].nunique()
            })
            
            feature_info.to_csv(
                output_path.replace('.csv', '_features.csv'),
                encoding='utf-8'
            )
            
            self.logger.info(f"数据已保存到: {output_path}")
            return True
        except Exception as e:
            self.logger.error(f"数据保存失败: {str(e)}")
            return False