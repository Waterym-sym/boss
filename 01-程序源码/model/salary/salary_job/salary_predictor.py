import pandas as pd
import numpy as np
import logging
import os
from datetime import datetime
import xgboost as xgb
from typing import Optional, Tuple, Dict
import sys
import os

# 添加项目根目录到Python路径
project_root = os.path.abspath(os.path.join(os.path.dirname(__file__), "../../.."))
sys.path.insert(0, project_root)

from .db_connector import DatabaseConnector
from .data_preprocessor import DataPreprocessor
from .model_optimizer import ModelOptimizer

class SalaryPredictor:
    """薪资预测器类"""
    
    def __init__(self):
        """初始化薪资预测器"""
        self.setup_logging()
        self.db_connector = DatabaseConnector()
        self.data_preprocessor = DataPreprocessor()
        self.model_optimizer = ModelOptimizer()
        self.model = None
        self.feature_names = None
        
    def setup_logging(self):
        """配置日志系统"""
        os.makedirs('logs', exist_ok=True)
        self.logger = logging.getLogger(__name__)
        handler = logging.FileHandler(
            f'logs/salary_predictor_{datetime.now().strftime("%Y%m%d_%H%M%S")}.log',
            encoding='utf-8'
        )
        handler.setFormatter(
            logging.Formatter('%(asctime)s - %(levelname)s - %(message)s')
        )
        self.logger.addHandler(handler)
        self.logger.setLevel(logging.INFO)
        
    def train(self) -> bool:
        """训练模型"""
        try:
            self.logger.info("开始训练模型...")
            
            # 1. 获取训练数据
            train_data = self.db_connector.get_training_data()
            if train_data is None:
                self.logger.error("获取训练数据失败")
                return False
                
            X_train, y_train = train_data
            
            # 2. 数据预处理
            try:
                X_train_processed = self.data_preprocessor.fit_transform(X_train)
                self.feature_names = self.data_preprocessor.get_feature_names()
            except Exception as e:
                self.logger.error(f"数据预处理失败: {str(e)}")
                return False
            
            # 3. XGBoost参数优化
            try:
                best_params, best_score = self.model_optimizer.optimize_xgboost_parameters(
                    X_train_processed, y_train
                )
                self.logger.info(f"最优参数: {best_params}")
                self.logger.info(f"最优RMSE得分: {best_score:.2f}")
            except Exception as e:
                self.logger.error(f"参数优化失败: {str(e)}")
                return False
            
            # 4. 训练最终模型
            try:
                self.model = xgb.XGBRegressor(
                    objective='reg:squarederror',
                    random_state=42,
                    **best_params
                )
                self.model.fit(X_train_processed, y_train)
                self.logger.info("模型训练完成")
            except Exception as e:
                self.logger.error(f"模型训练失败: {str(e)}")
                return False
            
            # 5. 评估模型性能
            try:
                metrics = self.model_optimizer.evaluate_model(
                    self.model, X_train_processed, y_train
                )
                self.logger.info("模型评估完成")
                
                # 获取特征重要性
                feature_importance = self.model_optimizer.get_feature_importance(
                    self.model, self.feature_names
                )
                self.logger.info("特征重要性分析完成")
                
                # 检查模型稳定性
                stability_metrics = self.model_optimizer.check_model_stability(
                    self.model, X_train_processed, y_train
                )
                self.logger.info("模型稳定性检查完成")
                
                return True
                
            except Exception as e:
                self.logger.error(f"模型评估失败: {str(e)}")
                return False
                
        except Exception as e:
            self.logger.error(f"模型训练失败: {str(e)}")
            return False
            
    def predict(self, X: pd.DataFrame) -> Optional[np.ndarray]:
        """预测薪资"""
        try:
            if self.model is None:
                self.logger.error("模型未训练")
                return None
                
            # 数据预处理
            X_processed = self.data_preprocessor.transform(X)
            
            # 预测
            predictions = self.model.predict(X_processed)
            
            return predictions
            
        except Exception as e:
            self.logger.error(f"预测失败: {str(e)}")
            return None
            
    def evaluate(self, X_test: pd.DataFrame, y_test: pd.Series) -> Optional[Dict]:
        """评估模型"""
        try:
            if self.model is None:
                self.logger.error("模型未训练")
                return None
                
            # 数据预处理
            X_test_processed = self.data_preprocessor.transform(X_test)
            
            # 评估模型
            metrics = self.model_optimizer.evaluate_model(
                self.model, X_test_processed, y_test
            )
            
            return metrics
            
        except Exception as e:
            self.logger.error(f"评估失败: {str(e)}")
            return None

if __name__ == "__main__":
    # 示例用法
    predictor = SalaryPredictor()
    
    # 训练模型
    if predictor.train():
        # 测试模型
        test_metrics = predictor.evaluate(pd.DataFrame(), pd.Series())
        if test_metrics:
            print("测试完成，评估指标:", test_metrics) 