import numpy as np
from typing import Dict, Tuple, Optional, List
from sklearn.model_selection import RandomizedSearchCV, cross_val_score
import xgboost as xgb
from sklearn.metrics import mean_squared_error, r2_score
import logging
from datetime import datetime
import os
import pandas as pd
import sys
import locale

class ModelOptimizer:
    """模型优化器类"""
    
    def __init__(self):
        """初始化模型优化器"""
        self.setup_logging()
        self.best_params = None
        self.best_score = None
        # 设置locale为UTF-8
        try:
            locale.setlocale(locale.LC_ALL, 'en_US.UTF-8')
        except locale.Error:
            pass
        
    def setup_logging(self):
        """配置日志"""
        os.makedirs('logs', exist_ok=True)
        
        # 避免重复初始化日志
        if not self.logger_exists():
            self.logger = logging.getLogger(__name__)
            
            # 使用ASCII安全的文件名
            timestamp = datetime.now().strftime("%Y%m%d_%H%M%S")
            log_file = os.path.join('logs', f'model_optimizer_{timestamp}.log')
            
            # 使用UTF-8编码处理日志
            formatter = logging.Formatter('%(asctime)s - %(levelname)s - %(message)s')
            handler = logging.FileHandler(log_file, encoding='utf-8', mode='w')
            handler.setFormatter(formatter)
            
            self.logger.addHandler(handler)
            self.logger.setLevel(logging.INFO)
            
    def logger_exists(self) -> bool:
        """检查logger是否已经存在"""
        return hasattr(self, 'logger') and bool(self.logger.handlers)
        
    def check_data_types(self, X: np.ndarray) -> bool:
        """检查数据类型是否都是数值型"""
        try:
            if isinstance(X, pd.DataFrame):
                non_numeric = X.select_dtypes(exclude=['int64', 'float64']).columns
                if len(non_numeric) > 0:
                    self.logger.error(f"发现非数值类型列: {non_numeric}")
                    return False
            elif isinstance(X, np.ndarray):
                if not np.issubdtype(X.dtype, np.number):
                    self.logger.error(f"数组类型不是数值型: {X.dtype}")
                    return False
            return True
        except Exception as e:
            self.logger.error(f"数据类型检查失败: {str(e)}")
            return False
            
    def optimize_xgboost_parameters(self, X: np.ndarray, y: np.ndarray) -> Tuple[Dict, float]:
        """优化XGBoost参数"""
        try:
            self.logger.info("开始优化XGBoost参数...")
            
            # 检查数据类型
            if not self.check_data_types(X):
                raise ValueError("输入数据包含非数值类型")
                
            # 确保数据为numpy数组
            X = np.asarray(X)
            y = np.asarray(y)
            
            # 定义参数搜索空间
            param_dist = {
                'n_estimators': [100, 200, 300, 500],
                'max_depth': [3, 4, 5, 6, 7],
                'learning_rate': [0.01, 0.05, 0.1],
                'min_child_weight': [1, 3, 5],
                'subsample': [0.6, 0.8, 1.0],
                'colsample_bytree': [0.6, 0.8, 1.0],
                'gamma': [0, 0.1, 0.2],
                'reg_alpha': [0, 0.1, 1],
                'reg_lambda': [0.1, 1, 5]
            }
            
            # 创建基础模型
            base_model = xgb.XGBRegressor(
                objective='reg:squarederror',
                random_state=42,
                n_jobs=-1
            )
            
            # 使用随机搜索进行参数优化
            random_search = RandomizedSearchCV(
                estimator=base_model,
                param_distributions=param_dist,
                n_iter=50,
                scoring='neg_mean_squared_error',
                cv=5,
                verbose=1,
                random_state=42,
                n_jobs=-1
            )
            
            # 执行参数搜索
            random_search.fit(X, y)
            
            # 获取最优参数和得分
            best_params = random_search.best_params_
            best_score = np.sqrt(-random_search.best_score_)  # 转换为RMSE
            
            self.logger.info(f"最优参数: {best_params}")
            self.logger.info(f"最优RMSE得分: {best_score:.2f}")
            
            # 保存最优参数
            self.best_params = best_params
            self.best_score = best_score
            
            return best_params, best_score
            
        except Exception as e:
            self.logger.error(f"参数优化失败: {str(e)}")
            raise
            
    # 添加别名以保持向后兼容
    optimize_parameters = optimize_xgboost_parameters
            
    def evaluate_model(self, model: xgb.XGBRegressor, X: np.ndarray, y: np.ndarray) -> Dict:
        """评估模型性能"""
        try:
            # 使用交叉验证评估模型
            cv_scores = cross_val_score(
                model,
                X, y,
                cv=5,
                scoring='neg_mean_squared_error',
                n_jobs=-1
            )
            
            # 计算评估指标
            rmse_scores = np.sqrt(-cv_scores)
            r2_scores = cross_val_score(
                model,
                X, y,
                cv=5,
                scoring='r2',
                n_jobs=-1
            )
            
            # 计算平均值和标准差
            metrics = {
                'rmse_mean': rmse_scores.mean(),
                'rmse_std': rmse_scores.std(),
                'r2_mean': r2_scores.mean(),
                'r2_std': r2_scores.std()
            }
            
            self.logger.info("模型评估结果:")
            self.logger.info(f"RMSE: {metrics['rmse_mean']:.2f} (+/- {metrics['rmse_std']*2:.2f})")
            self.logger.info(f"R2: {metrics['r2_mean']:.2f} (+/- {metrics['r2_std']*2:.2f})")
            
            return metrics
            
        except Exception as e:
            self.logger.error(f"模型评估失败: {str(e)}")
            raise
            
    def get_feature_importance(self, model: xgb.XGBRegressor, feature_names: List[str]) -> pd.DataFrame:
        """获取特征重要性"""
        try:
            # 获取特征重要性分数
            importance_scores = model.feature_importances_
            
            # 创建特征重要性DataFrame
            feature_importance = pd.DataFrame({
                'feature': feature_names,
                'importance': importance_scores
            })
            
            # 按重要性排序
            feature_importance = feature_importance.sort_values(
                'importance',
                ascending=False
            ).reset_index(drop=True)
            
            self.logger.info("\n特征重要性:")
            for _, row in feature_importance.iterrows():
                self.logger.info(f"{row['feature']}: {row['importance']:.4f}")
                
            return feature_importance
            
        except Exception as e:
            self.logger.error(f"获取特征重要性失败: {str(e)}")
            raise
            
    def analyze_feature_importance(self, model, feature_names: List[str]) -> pd.DataFrame:
        """分析特征重要性
        
        Args:
            model: 训练好的XGBoost模型
            feature_names: 特征名称列表
            
        Returns:
            pd.DataFrame: 特征重要性排序
        """
        try:
            # 获取特征重要性
            importance = model.feature_importances_
            
            # 创建特征重要性DataFrame
            feature_importance = pd.DataFrame({
                'feature': feature_names,
                'importance': importance
            })
            
            # 按重要性排序
            feature_importance = feature_importance.sort_values(
                'importance', ascending=False
            ).reset_index(drop=True)
            
            # 计算累计重要性
            feature_importance['cumulative_importance'] = feature_importance['importance'].cumsum()
            
            self.logger.info("特征重要性分析完成")
            self.logger.info("\n前10个重要特征:")
            self.logger.info(feature_importance.head(10).to_string())
            
            return feature_importance
            
        except Exception as e:
            self.logger.error(f"特征重要性分析失败: {str(e)}")
            return None
            
    def check_model_stability(self, model, X: pd.DataFrame, y: pd.Series, 
                            n_splits: int = 5) -> Dict[str, float]:
        """检查模型稳定性
        
        Args:
            model: 训练好的模型
            X: 特征数据
            y: 目标变量
            n_splits: 交叉验证折数
            
        Returns:
            Dict[str, float]: 稳定性指标
        """
        try:
            # 执行交叉验证
            cv_scores = cross_val_score(
                model, X, y, cv=n_splits, scoring='r2'
            )
            
            # 计算稳定性指标
            stability_metrics = {
                'mean_cv_score': float(cv_scores.mean()),
                'cv_score_std': float(cv_scores.std()),
                'cv_score_range': float(cv_scores.max() - cv_scores.min()),
                'coefficient_of_variation': float(cv_scores.std() / cv_scores.mean())
            }
            
            self.logger.info("模型稳定性检查完成")
            self.logger.info(f"平均交叉验证得分: {stability_metrics['mean_cv_score']:.4f}")
            self.logger.info(f"得分标准差: {stability_metrics['cv_score_std']:.4f}")
            self.logger.info(f"得分范围: {stability_metrics['cv_score_range']:.4f}")
            self.logger.info(f"变异系数: {stability_metrics['coefficient_of_variation']:.4f}")
            
            return stability_metrics
            
        except Exception as e:
            self.logger.error(f"模型稳定性检查失败: {str(e)}")
            return None 