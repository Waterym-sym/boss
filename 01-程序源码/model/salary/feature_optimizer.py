import numpy as np
import pandas as pd
from sklearn.preprocessing import PolynomialFeatures
from sklearn.feature_selection import SelectKBest, f_regression
from sklearn.decomposition import PCA
import logging
from typing import Optional, List

class FeatureOptimizer:
    def __init__(self):
        """初始化特征优化器"""
        self.logger = logging.getLogger(__name__)
        
    def create_polynomial_features(self, X: pd.DataFrame, degree: int = 2) -> pd.DataFrame:
        """创建多项式特征"""
        try:
            poly = PolynomialFeatures(degree=degree, include_bias=False)
            poly_features = poly.fit_transform(X)
            
            # 生成特征名称
            feature_names = poly.get_feature_names_out(X.columns)
            
            return pd.DataFrame(poly_features, columns=feature_names)
            
        except Exception as e:
            self.logger.error(f"多项式特征创建失败: {str(e)}")
            return X
            
    def create_feature_interactions(self, X: pd.DataFrame) -> pd.DataFrame:
        """创建特征交互项"""
        try:
            df = X.copy()
            numeric_cols = df.select_dtypes(include=[np.number]).columns
            
            # 创建一阶交互特征
            for i in range(len(numeric_cols)):
                for j in range(i + 1, len(numeric_cols)):
                    col1, col2 = numeric_cols[i], numeric_cols[j]
                    interaction_name = f"{col1}_{col2}_interaction"
                    df[interaction_name] = df[col1] * df[col2]
            
            return df
            
        except Exception as e:
            self.logger.error(f"特征交互创建失败: {str(e)}")
            return X
            
    def select_best_features(self, X: pd.DataFrame, y: Optional[pd.Series] = None, 
                           n_features: int = 50) -> pd.DataFrame:
        """选择最佳特征"""
        try:
            if y is not None:
                # 使用F检验选择特征
                selector = SelectKBest(score_func=f_regression, k=n_features)
                selected_features = selector.fit_transform(X, y)
                selected_mask = selector.get_support()
                
                # 获取选中的特征名称
                selected_columns = X.columns[selected_mask]
                return pd.DataFrame(selected_features, columns=selected_columns)
            else:
                # 如果没有目标变量，使用PCA降维
                pca = PCA(n_components=min(n_features, X.shape[1]))
                pca_features = pca.fit_transform(X)
                
                # 生成PCA特征名称
                pca_columns = [f'pca_component_{i+1}' for i in range(pca_features.shape[1])]
                return pd.DataFrame(pca_features, columns=pca_columns)
            
        except Exception as e:
            self.logger.error(f"特征选择失败: {str(e)}")
            return X
            
    def create_statistical_features(self, X: pd.DataFrame) -> pd.DataFrame:
        """创建统计特征"""
        try:
            df = X.copy()
            numeric_cols = df.select_dtypes(include=[np.number]).columns
            
            # 添加统计特征
            df['mean_features'] = df[numeric_cols].mean(axis=1)
            df['std_features'] = df[numeric_cols].std(axis=1)
            df['max_features'] = df[numeric_cols].max(axis=1)
            df['min_features'] = df[numeric_cols].min(axis=1)
            df['median_features'] = df[numeric_cols].median(axis=1)
            
            return df
            
        except Exception as e:
            self.logger.error(f"统计特征创建失败: {str(e)}")
            return X
            
    def create_domain_features(self, X: pd.DataFrame) -> pd.DataFrame:
        """创建领域特征"""
        try:
            df = X.copy()
            
            # 示例：计算经验年限与教育水平的比率
            if 'experience_years' in df.columns and 'education_level' in df.columns:
                df['experience_education_ratio'] = df['experience_years'] / df['education_level']
            
            # 示例：计算公司规模对数
            if 'company_size' in df.columns:
                df['company_size_log'] = np.log1p(df['company_size'])
            
            # 示例：计算技能数量
            if 'skills' in df.columns:
                df['skill_count'] = df['skills'].str.count(',') + 1
            
            return df
            
        except Exception as e:
            self.logger.error(f"领域特征创建失败: {str(e)}")
            return X
            
    def remove_low_variance_features(self, X: pd.DataFrame, threshold: float = 0.01) -> pd.DataFrame:
        """移除低方差特征"""
        try:
            # 计算每个特征的方差
            variances = X.var()
            
            # 找出方差大于阈值的特征
            high_variance_features = variances[variances > threshold].index
            
            return X[high_variance_features]
            
        except Exception as e:
            self.logger.error(f"低方差特征移除失败: {str(e)}")
            return X
            
    def remove_highly_correlated_features(self, X: pd.DataFrame, threshold: float = 0.95) -> pd.DataFrame:
        """移除高相关性特征"""
        try:
            # 计算相关性矩阵
            corr_matrix = X.corr().abs()
            
            # 获取上三角矩阵
            upper = corr_matrix.where(np.triu(np.ones(corr_matrix.shape), k=1).astype(bool))
            
            # 找出相关性高于阈值的特征
            to_drop = [column for column in upper.columns if any(upper[column] > threshold)]
            
            return X.drop(columns=to_drop)
            
        except Exception as e:
            self.logger.error(f"高相关性特征移除失败: {str(e)}")
            return X 