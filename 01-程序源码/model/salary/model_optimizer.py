import numpy as np
import pandas as pd
from sklearn.model_selection import GridSearchCV, cross_val_score
from sklearn.metrics import mean_squared_error, r2_score
import logging
from typing import Dict, Tuple, Optional, List
import warnings
import os
from datetime import datetime

class ModelOptimizer:
    def __init__(self):
        """初始化模型优化器"""
        self.logger = logging.getLogger(__name__)
        # 添加文件处理器
        os.makedirs('logs', exist_ok=True)
        file_handler = logging.FileHandler(
            f'logs/model_optimizer_{datetime.now().strftime("%Y%m%d_%H%M%S")}.log',
            encoding='utf-8'
        )
        file_handler.setFormatter(
            logging.Formatter('%(asctime)s - %(levelname)s - %(message)s')
        )
        self.logger.addHandler(file_handler)
        self.logger.setLevel(logging.INFO)
        
    def optimize_xgboost(self, X: pd.DataFrame, y: pd.Series) -> Tuple[Optional[Dict], Optional[float]]:
        """优化XGBoost模型参数"""
        try:
            from xgboost import XGBRegressor
            
            # 简化参数网格
            param_grid = {
                'n_estimators': [100],
                'max_depth': [3, 5],
                'learning_rate': [0.1]
            }
            
            # 创建基础模型
            base_model = XGBRegressor(
                random_state=42,
                n_jobs=-1,
                verbosity=0,
                objective='reg:squarederror'
            )
            
            # 使用GridSearchCV进行参数优化
            grid_search = GridSearchCV(
                estimator=base_model,
                param_grid=param_grid,
                cv=3,  # 减少交叉验证折数
                scoring='r2',
                n_jobs=1,  # 避免并行导致的问题
                verbose=0
            )
            
            # 执行网格搜索
            with warnings.catch_warnings():
                warnings.simplefilter("ignore")
                grid_search.fit(X, y)
            
            # 记录结果
            try:
                self.logger.info("XGBoost优化完成")
                self.logger.info("最佳参数: %s", str(grid_search.best_params_))
                self.logger.info("最佳得分: %.4f", grid_search.best_score_)
            except Exception as log_error:
                self.logger.error("记录结果时出错: %s", str(log_error))
            
            return grid_search.best_params_, grid_search.best_score_
            
        except Exception as e:
            self.logger.error("XGBoost参数优化失败: %s", str(e))
            return None, None
            
    def optimize_catboost(self, X: pd.DataFrame, y: pd.Series) -> Tuple[Optional[Dict], Optional[float]]:
        """优化CatBoost模型参数"""
        try:
            from catboost import CatBoostRegressor
            
            param_grid = {
                'iterations': [500, 1000],
                'learning_rate': [0.01, 0.05],
                'depth': [4, 6],
                'l2_leaf_reg': [3, 5]
            }
            
            model = CatBoostRegressor(random_state=42, verbose=False)
            grid_search = GridSearchCV(
                model, param_grid, cv=5, scoring='r2', n_jobs=-1
            )
            grid_search.fit(X, y)
            
            return grid_search.best_params_, grid_search.best_score_
            
        except Exception as e:
            self.logger.error(f"CatBoost参数优化失败: {str(e)}")
            return None, None
            
    def optimize_lightgbm(self, X: pd.DataFrame, y: pd.Series) -> Tuple[Optional[Dict], Optional[float]]:
        """优化LightGBM模型参数"""
        try:
            from lightgbm import LGBMRegressor
            
            param_grid = {
                'n_estimators': [500, 1000],
                'learning_rate': [0.01, 0.05],
                'num_leaves': [31, 63],
                'max_depth': [4, 6],
                'min_child_samples': [20, 50]
            }
            
            model = LGBMRegressor(random_state=42)
            grid_search = GridSearchCV(
                model, param_grid, cv=5, scoring='r2', n_jobs=-1
            )
            grid_search.fit(X, y)
            
            return grid_search.best_params_, grid_search.best_score_
            
        except Exception as e:
            self.logger.error(f"LightGBM参数优化失败: {str(e)}")
            return None, None
            
    def evaluate_model(self, model, X_train, y_train, X_test, y_test) -> Optional[Dict]:
        """评估模型性能"""
        try:
            metrics = {}
            
            # 训练集性能
            y_train_pred = model.predict(X_train)
            metrics['train_mse'] = mean_squared_error(y_train, y_train_pred)
            metrics['train_r2'] = r2_score(y_train, y_train_pred)
            
            # 测试集性能
            y_test_pred = model.predict(X_test)
            metrics['test_mse'] = mean_squared_error(y_test, y_test_pred)
            metrics['test_r2'] = r2_score(y_test, y_test_pred)
            
            # 计算过拟合程度
            metrics['overfit_score'] = metrics['train_r2'] - metrics['test_r2']
            
            return metrics
            
        except Exception as e:
            self.logger.error(f"模型评估失败: {str(e)}")
            return None
            
    def analyze_feature_importance(self, model, feature_names) -> Optional[pd.DataFrame]:
        """分析特征重要性"""
        try:
            if hasattr(model, 'feature_importances_'):
                importance = model.feature_importances_
            elif hasattr(model, 'coef_'):
                importance = np.abs(model.coef_)
            else:
                return None
                
            feature_importance = pd.DataFrame({
                'feature': feature_names,
                'importance': importance
            })
            return feature_importance.sort_values('importance', ascending=False)
            
        except Exception as e:
            self.logger.error(f"特征重要性分析失败: {str(e)}")
            return None
            
    def check_model_stability(self, model, X, y, n_splits=5) -> Optional[Dict]:
        """检查模型稳定性"""
        try:
            # 交叉验证得分
            cv_scores = cross_val_score(model, X, y, cv=n_splits, scoring='r2')
            
            stability_metrics = {
                'cv_mean': cv_scores.mean(),
                'cv_std': cv_scores.std(),
                'cv_min': cv_scores.min(),
                'cv_max': cv_scores.max()
            }
            
            # 计算稳定性得分
            stability_metrics['stability_score'] = 1 - (cv_scores.std() / cv_scores.mean())
            
            return stability_metrics
            
        except Exception as e:
            self.logger.error(f"模型稳定性检查失败: {str(e)}")
            return None 