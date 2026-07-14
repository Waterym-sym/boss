import pandas as pd
import numpy as np
from typing import Tuple, Dict, List
import logging

class DataValidator:
    """数据验证和清洗类"""
    
    def __init__(self):
        """初始化验证器"""
        self.logger = logging.getLogger(__name__)
        
        # 定义数据类型映射
        self.dtype_mapping = {
            'education_level': 'float64',
            'work_years': 'float64',
            'company_size': 'float64',
            'avg_salary': 'float64',
            'job_title': 'str',
            'city': 'str',
            'district': 'str',
            'company_type': 'str',
            'industry': 'str'
        }
        
        # 定义数值范围限制
        self.value_ranges = {
            'education_level': (0, 6),  # 0-6级教育水平
            'work_years': (0, 50),  # 0-50年工作经验
            'company_size': (0, 1000000),  # 公司规模（人数）
            'avg_salary': (0, 1000000)  # 月薪（元）
        }
        
    def validate_and_clean(self, df: pd.DataFrame) -> Tuple[pd.DataFrame, Dict[str, List]]:
        """验证和清洗数据
        
        Args:
            df: 输入数据框
            
        Returns:
            Tuple[pd.DataFrame, Dict[str, List]]: 清洗后的数据框和问题记录
        """
        issues = {
            'missing_values': [],
            'outliers': [],
            'invalid_values': []
        }
        
        # 复制数据框以避免修改原始数据
        df = df.copy()
        
        # 1. 检查必需字段
        required_fields = list(self.dtype_mapping.keys())
        for field in required_fields:
            if field not in df.columns:
                issues['missing_values'].append(f"缺少必需字段: {field}")
        
        # 2. 数据类型转换和验证
        for column, dtype in self.dtype_mapping.items():
            if column in df.columns:
                try:
                    if dtype == 'float64':
                        df[column] = pd.to_numeric(df[column], errors='coerce')
                    elif dtype == 'str':
                        df[column] = df[column].astype(str)
                except Exception as e:
                    issues['invalid_values'].append(f"{column}数据类型转换失败: {str(e)}")
        
        # 3. 处理缺失值
        missing_counts = df[required_fields].isnull().sum()
        for field, count in missing_counts.items():
            if count > 0:
                issues['missing_values'].append(f"{field}: {count}个缺失值")
        
        # 4. 数值范围验证和异常值检测
        for field, (min_val, max_val) in self.value_ranges.items():
            if field in df.columns:
                # 范围验证
                invalid_range = df[
                    (df[field] < min_val) | 
                    (df[field] > max_val)
                ]
                if len(invalid_range) > 0:
                    issues['invalid_values'].append(
                        f"{field}: {len(invalid_range)}个值超出有效范围"
                    )
                
                # 异常值检测（使用IQR方法）
                q1 = df[field].quantile(0.25)
                q3 = df[field].quantile(0.75)
                iqr = q3 - q1
                lower_bound = q1 - 1.5 * iqr
                upper_bound = q3 + 1.5 * iqr
                
                outliers = df[
                    (df[field] < lower_bound) | 
                    (df[field] > upper_bound)
                ]
                if len(outliers) > 0:
                    issues['outliers'].append(
                        f"{field}: {len(outliers)}个异常值"
                    )
        
        # 5. 数据清洗
        # 5.1 移除无效值
        for field, (min_val, max_val) in self.value_ranges.items():
            df = df[
                (df[field].notna()) & 
                (df[field] >= min_val) & 
                (df[field] <= max_val)
            ]
        
        # 5.2 填充缺失值
        for column, dtype in self.dtype_mapping.items():
            if column in df.columns:
                if dtype == 'float64':
                    df[column] = df[column].fillna(df[column].median())
                elif dtype == 'str':
                    df[column] = df[column].fillna('未知')
        
        # 5.3 标准化字符串值
        for column, dtype in self.dtype_mapping.items():
            if dtype == 'str' and column in df.columns:
                df[column] = df[column].str.strip()
                df[column] = df[column].replace('', '未知')
        
        return df, issues 