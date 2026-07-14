# 增强版模型训练器
import numpy as np
import pandas as pd
from sklearn.model_selection import KFold, cross_val_score, train_test_split
from sklearn.linear_model import Ridge, Lasso, ElasticNet
from sklearn.svm import SVR
from sklearn.preprocessing import StandardScaler
from sklearn.metrics import mean_squared_error, r2_score
import joblib
import logging
from datetime import datetime
import os
from concurrent.futures import ProcessPoolExecutor
import hashlib
import json
from model.salary.gradient_boosting_models import GradientBoostingEnsemble
import matplotlib.pyplot as plt
import seaborn as sns
from typing import Dict, List, Any, Tuple, Optional
from model.salary.model_optimizer import ModelOptimizer
from model.salary.feature_optimizer import FeatureOptimizer


class EnhancedModelTrainer:
    def __init__(self, config_path: str = None):
        """初始化增强型模型训练器"""
        self.setup_logging()
        self.load_config(config_path)
        self.model_optimizer = ModelOptimizer()
        self.feature_optimizer = FeatureOptimizer()
        self.best_model = None
        self.feature_names = None
        
    def setup_logging(self):
        """配置日志系统"""
        os.makedirs('logs', exist_ok=True)
        self.logger = logging.getLogger(__name__)
        handler = logging.FileHandler(
            f'logs/model_trainer_{datetime.now().strftime("%Y%m%d_%H%M%S")}.log',
            encoding='utf-8'
        )
        handler.setFormatter(
            logging.Formatter('%(asctime)s - %(levelname)s - %(message)s')
        )
        self.logger.addHandler(handler)
        self.logger.setLevel(logging.INFO)
        
    def load_config(self, config_path: str):
        """加载配置文件"""
        if config_path and os.path.exists(config_path):
            with open(config_path, 'r', encoding='utf-8') as f:
                self.config = json.load(f)
        else:
            self.config = {
                'model_params': {
                    'xgboost': {
                        'n_estimators': 1000,
                        'learning_rate': 0.01,
                        'max_depth': 5
                    },
                    'catboost': {
                        'iterations': 1000,
                        'learning_rate': 0.01,
                        'depth': 6
                    },
                    'lightgbm': {
                        'n_estimators': 1000,
                        'learning_rate': 0.01,
                        'num_leaves': 31
                    }
                },
                'feature_engineering': {
                    'use_polynomial': True,
                    'polynomial_degree': 2,
                    'use_interactions': True,
                    'n_components': 10
                },
                'training': {
                    'test_size': 0.2,
                    'random_state': 42,
                    'n_splits': 5
                }
            }
            
    def prepare_data(self, X: pd.DataFrame) -> Tuple[pd.DataFrame, pd.Series]:
        """准备训练数据"""
        try:
            # 特征工程
            if self.config['feature_engineering']['use_polynomial']:
                X = self.feature_optimizer.create_polynomial_features(
                    X, 
                    degree=self.config['feature_engineering']['polynomial_degree']
                )
            
            if self.config['feature_engineering']['use_interactions']:
                X = self.feature_optimizer.create_feature_interactions(X)
            
            # 特征选择
            X = self.feature_optimizer.select_best_features(
                X,
                n_features=self.config['feature_engineering'].get('n_features', 50)
            )
            
            self.feature_names = X.columns
            return X
            
        except Exception as e:
            self.logger.error(f"数据准备失败: {str(e)}")
            return None
            
    def cross_validate_models(self, X: pd.DataFrame, y: pd.Series) -> Dict[str, Dict[str, float]]:
        """交叉验证多个模型"""
        try:
            results = {}
            models = {
                'xgboost': self.train_xgboost,
                'catboost': self.train_catboost,
                'lightgbm': self.train_lightgbm
            }
            
            for name, train_func in models.items():
                self.logger.info(f"交叉验证 {name} 模型...")
                model = train_func(X, y)
                if model is not None:
                    scores = cross_val_score(
                        model, X, y,
                        cv=self.config['training']['n_splits'],
                        scoring='r2'
                    )
                    results[name] = {
                        'mean_score': scores.mean(),
                        'std_score': scores.std()
                    }
                    self.logger.info(f"{name} 交叉验证得分: {scores.mean():.4f} (+/- {scores.std() * 2:.4f})")
            
            return results
            
        except Exception as e:
            self.logger.error(f"交叉验证失败: {str(e)}")
            return None
            
    def train_model(self, X: pd.DataFrame, y: pd.Series, model_type: str) -> Tuple[Any, Dict[str, float]]:
        """训练最终模型"""
        try:
            # 划分训练集和测试集
            X_train, X_test, y_train, y_test = train_test_split(
                X, y,
                test_size=self.config['training']['test_size'],
                random_state=self.config['training']['random_state']
            )
            
            # 根据模型类型选择训练函数
            train_funcs = {
                'xgboost': self.train_xgboost,
                'catboost': self.train_catboost,
                'lightgbm': self.train_lightgbm
            }
            
            if model_type not in train_funcs:
                raise ValueError(f"不支持的模型类型: {model_type}")
            
            # 训练模型
            model = train_funcs[model_type](X_train, y_train)
            if model is None:
                raise Exception(f"{model_type} 模型训练失败")
            
            # 评估模型
            metrics = self.model_optimizer.evaluate_model(model, X_train, y_train, X_test, y_test)
            if metrics is None:
                raise Exception("模型评估失败")
            
            # 分析特征重要性
            feature_importance = self.model_optimizer.analyze_feature_importance(model, self.feature_names)
            if feature_importance is not None:
                metrics['feature_importance'] = feature_importance.to_dict('records')
            
            # 检查模型稳定性
            stability_metrics = self.model_optimizer.check_model_stability(model, X, y)
            if stability_metrics is not None:
                metrics.update(stability_metrics)
            
            self.best_model = model
            return model, metrics
            
        except Exception as e:
            self.logger.error(f"模型训练失败: {str(e)}")
            return None, None
            
    def train_xgboost(self, X: pd.DataFrame, y: pd.Series) -> Any:
        """训练XGBoost模型"""
        try:
            from xgboost import XGBRegressor
            
            # 优化参数
            best_params, _ = self.model_optimizer.optimize_xgboost(X, y)
            if best_params is None:
                best_params = self.config['model_params']['xgboost']
            
            # 训练模型
            model = XGBRegressor(**best_params, random_state=42)
            model.fit(X, y)
            
            return model
            
        except Exception as e:
            self.logger.error(f"XGBoost训练失败: {str(e)}")
            return None
            
    def train_catboost(self, X: pd.DataFrame, y: pd.Series) -> Any:
        """训练CatBoost模型"""
        try:
            from catboost import CatBoostRegressor
            
            # 优化参数
            best_params, _ = self.model_optimizer.optimize_catboost(X, y)
            if best_params is None:
                best_params = self.config['model_params']['catboost']
            
            # 训练模型
            model = CatBoostRegressor(**best_params, random_state=42, verbose=False)
            model.fit(X, y)
            
            return model
            
        except Exception as e:
            self.logger.error(f"CatBoost训练失败: {str(e)}")
            return None
            
    def train_lightgbm(self, X: pd.DataFrame, y: pd.Series) -> Any:
        """训练LightGBM模型"""
        try:
            from lightgbm import LGBMRegressor
            
            # 优化参数
            best_params, _ = self.model_optimizer.optimize_lightgbm(X, y)
            if best_params is None:
                best_params = self.config['model_params']['lightgbm']
            
            # 训练模型
            model = LGBMRegressor(**best_params, random_state=42)
            model.fit(X, y)
            
            return model
            
        except Exception as e:
            self.logger.error(f"LightGBM训练失败: {str(e)}")
            return None
            
    def save_model(self, path: str):
        """保存模型"""
        try:
            if self.best_model is None:
                raise Exception("没有可保存的模型")
                
            # 创建保存目录
            os.makedirs(os.path.dirname(path), exist_ok=True)
            
            # 保存模型
            joblib.dump(self.best_model, path)
            self.logger.info(f"模型已保存到: {path}")
            
        except Exception as e:
            self.logger.error(f"模型保存失败: {str(e)}")
            
    def load_model(self, path: str):
        """加载模型"""
        try:
            if not os.path.exists(path):
                raise FileNotFoundError(f"模型文件不存在: {path}")
                
            # 加载模型
            self.best_model = joblib.load(path)
            self.logger.info(f"模型已加载: {path}")
            
        except Exception as e:
            self.logger.error(f"模型加载失败: {str(e)}")

class EnhancedSalaryPredictor:
    def __init__(self, model_path: str = None):
        """初始化薪资预测器"""
        self.model = None
        if model_path:
            self.load_model(model_path)
            
    def load_model(self, path: str):
        """加载模型"""
        try:
            self.model = joblib.load(path)
        except Exception as e:
            print(f"模型加载失败: {str(e)}")
            
    def predict(self, X: pd.DataFrame) -> np.ndarray:
        """预测薪资"""
        try:
            if self.model is None:
                raise Exception("模型未加载")
            return self.model.predict(X)
        except Exception as e:
            print(f"预测失败: {str(e)}")
            return None
            
    def predict_with_confidence(self, X: pd.DataFrame) -> Tuple[np.ndarray, np.ndarray]:
        """预测薪资并返回置信度"""
        try:
            if self.model is None:
                raise Exception("模型未加载")
                
            # 获取预测值
            predictions = self.model.predict(X)
            
            # 计算置信度（使用预测方差作为置信度的代理）
            if hasattr(self.model, 'predict_proba'):
                confidence = self.model.predict_proba(X)
            else:
                # 如果模型不支持概率预测，使用简单的启发式方法
                confidence = np.ones_like(predictions) * 0.8
                
            return predictions, confidence
            
        except Exception as e:
            print(f"预测失败: {str(e)}")
            return None, None

class ModelMonitor:
    def __init__(self):
        """初始化模型监控器"""
        self.setup_logging()
        self.metrics_history = []
        
    def setup_logging(self):
        """配置日志系统"""
        os.makedirs('logs', exist_ok=True)
        self.logger = logging.getLogger(__name__)
        handler = logging.FileHandler(
            f'logs/model_monitor_{datetime.now().strftime("%Y%m%d_%H%M%S")}.log',
            encoding='utf-8'
        )
        handler.setFormatter(
            logging.Formatter('%(asctime)s - %(levelname)s - %(message)s')
        )
        self.logger.addHandler(handler)
        self.logger.setLevel(logging.INFO)
        
    def log_metrics(self, metrics: Dict[str, float]):
        """记录模型指标"""
        try:
            self.metrics_history.append({
                'timestamp': datetime.now().isoformat(),
                **metrics
            })
            
            self.logger.info("模型指标:")
            for metric, value in metrics.items():
                self.logger.info(f"{metric}: {value:.4f}")
                
        except Exception as e:
            self.logger.error(f"指标记录失败: {str(e)}")
            
    def check_model_drift(self, new_metrics: Dict[str, float], threshold: float = 0.1) -> bool:
        """检查模型漂移"""
        try:
            if not self.metrics_history:
                return False
                
            # 获取基准指标
            baseline = self.metrics_history[0]
            
            # 计算指标变化
            drift_detected = False
            for metric in new_metrics:
                if metric in baseline:
                    change = abs(new_metrics[metric] - baseline[metric]) / baseline[metric]
                    if change > threshold:
                        self.logger.warning(f"检测到模型漂移: {metric} 变化 {change:.2%}")
                        drift_detected = True
                        
            return drift_detected
            
        except Exception as e:
            self.logger.error(f"模型漂移检查失败: {str(e)}")
            return False
            
    def plot_metrics_trend(self, metric_name: str, save_path: str = None):
        """绘制指标趋势图"""
        try:
            if not self.metrics_history:
                raise ValueError("没有历史指标数据")
                
            # 提取数据
            df = pd.DataFrame(self.metrics_history)
            df['timestamp'] = pd.to_datetime(df['timestamp'])
            
            # 绘制趋势图
            plt.figure(figsize=(10, 6))
            plt.plot(df['timestamp'], df[metric_name], marker='o')
            plt.title(f'{metric_name} 趋势')
            plt.xlabel('时间')
            plt.ylabel(metric_name)
            plt.xticks(rotation=45)
            plt.tight_layout()
            
            if save_path:
                plt.savefig(save_path)
            plt.close()
            
        except Exception as e:
            self.logger.error(f"指标趋势图绘制失败: {str(e)}")
            
    def generate_monitoring_report(self, save_path: str = None):
        """生成监控报告"""
        try:
            if not self.metrics_history:
                raise ValueError("没有历史指标数据")
                
            # 创建报告
            report = {
                'timestamp': datetime.now().isoformat(),
                'metrics_summary': {},
                'drift_analysis': {},
                'recommendations': []
            }
            
            # 计算指标统计
            df = pd.DataFrame(self.metrics_history)
            for metric in df.columns:
                if metric != 'timestamp':
                    report['metrics_summary'][metric] = {
                        'mean': df[metric].mean(),
                        'std': df[metric].std(),
                        'min': df[metric].min(),
                        'max': df[metric].max()
                    }
                    
            # 分析趋势
            for metric in df.columns:
                if metric != 'timestamp':
                    trend = np.polyfit(range(len(df)), df[metric], 1)[0]
                    report['drift_analysis'][metric] = {
                        'trend': trend,
                        'is_concerning': abs(trend) > 0.01
                    }
                    
            # 生成建议
            for metric, analysis in report['drift_analysis'].items():
                if analysis['is_concerning']:
                    if analysis['trend'] > 0:
                        report['recommendations'].append(
                            f"{metric} 显示上升趋势，建议监控模型性能"
                        )
                    else:
                        report['recommendations'].append(
                            f"{metric} 显示下降趋势，建议考虑重新训练模型"
                        )
                        
            # 保存报告
            if save_path:
                with open(save_path, 'w', encoding='utf-8') as f:
                    json.dump(report, f, ensure_ascii=False, indent=2)
                    
            return report
            
        except Exception as e:
            self.logger.error(f"监控报告生成失败: {str(e)}")
            return None