# 梯度提升树模型
import numpy as np
import pandas as pd
from sklearn.model_selection import KFold, cross_val_score
from sklearn.metrics import mean_squared_error, r2_score
from xgboost import XGBRegressor
from lightgbm import LGBMRegressor
from catboost import CatBoostRegressor
import joblib
import logging
from datetime import datetime
import os
import json

class GradientBoostingEnsemble:
    def __init__(self, model_dir='model/salary/gradient_boosting'):
        """初始化梯度提升树集成模型"""
        self.model_dir = model_dir
        self.setup_logging()
        self.setup_models()
        os.makedirs(model_dir, exist_ok=True)
        
    def setup_logging(self):
        """配置日志系统"""
        os.makedirs('logs', exist_ok=True)
        self.logger = logging.getLogger(__name__)
        handler = logging.FileHandler(
            f'logs/gradient_boosting_{datetime.now().strftime("%Y%m%d_%H%M%S")}.log',
            encoding='utf-8'
        )
        handler.setFormatter(
            logging.Formatter('%(asctime)s - %(levelname)s - %(message)s')
        )
        self.logger.addHandler(handler)
        self.logger.setLevel(logging.INFO)
        
    def setup_models(self):
        """配置各个梯度提升树模型"""
        # 减少模型复杂度以防止过拟合
        self.models = {
            'xgboost': XGBRegressor(
                n_estimators=50,
                learning_rate=0.01,
                max_depth=3,
                min_child_weight=5,
                subsample=0.7,
                colsample_bytree=0.7,
                reg_alpha=0.1,
                reg_lambda=0.1,
                gamma=1,
                objective='reg:squarederror',
                random_state=42
            ),
            'lightgbm': LGBMRegressor(
                n_estimators=50,
                learning_rate=0.01,
                max_depth=3,
                num_leaves=8,
                min_child_samples=10,
                subsample=0.7,
                colsample_bytree=0.7,
                reg_alpha=0.1,
                reg_lambda=0.1,
                objective='regression',
                random_state=42,
                verbose=-1
            ),
            'catboost': CatBoostRegressor(
                iterations=100,  # 适当增加迭代次数以确保收敛
                learning_rate=0.01,  # 保持较小的学习率
                depth=4,  # 略微增加树深度以捕获更复杂的特征关系
                l2_leaf_reg=3,  # 适当降低L2正则化强度
                min_data_in_leaf=15,  # 增加叶子节点最小样本数
                subsample=0.8,  # 增加样本采样比例
                rsm=0.8,  # 增加特征采样比例
                leaf_estimation_iterations=10,  # 增加叶子估计迭代次数
                random_strength=0.5,  # 降低随机性
                early_stopping_rounds=20,  # 添加早停机制
                eval_metric='RMSE',  # 使用RMSE作为评估指标
                loss_function='RMSE',  # 使用RMSE作为损失函数
                bootstrap_type='Bernoulli',  # 使用伯努利采样
                random_state=42,
                verbose=False
            )
        }
        
    def train_model(self, model_name, X, y, cv_folds=5):
        """训练单个模型"""
        try:
            model = self.models[model_name]
            self.logger.info(f"开始训练 {model_name} 模型")
            
            # 交叉验证
            kf = KFold(n_splits=cv_folds, shuffle=True, random_state=42)
            scores = []
            
            for train_idx, val_idx in kf.split(X):
                X_train, X_val = X.iloc[train_idx], X.iloc[val_idx]
                y_train, y_val = y.iloc[train_idx], y.iloc[val_idx]
                
                # 训练模型
                model.fit(X_train, y_train)
                
                # 验证集评估
                y_pred = model.predict(X_val)
                score = r2_score(y_val, y_pred)
                scores.append(score)
            
            # 在全部数据上训练最终模型
            model.fit(X, y)
            
            mean_score = np.mean(scores)
            std_score = np.std(scores)
            
            self.logger.info(
                f"{model_name} 交叉验证结果:\n"
                f"平均R2: {mean_score:.4f} (+/- {std_score:.4f})"
            )
            
            return {
                'model': model,
                'cv_scores': scores,  # 改为普通列表而不是numpy数组
                'mean_score': float(mean_score),  # 确保是原生Python类型
                'std_score': float(std_score)  # 确保是原生Python类型
            }
        except Exception as e:
            self.logger.error(f"{model_name} 训练失败: {str(e)}")
            return None
            
    def train_all_models(self, X, y, cv_folds=5):
        """训练所有梯度提升树模型"""
        results = {}
        for model_name in self.models.keys():
            result = self.train_model(model_name, X, y, cv_folds)
            if result is not None:
                # 只保存可序列化的信息
                results[model_name] = {
                    'cv_scores': result['cv_scores'],
                    'mean_score': result['mean_score'],
                    'std_score': result['std_score']
                }
                # 单独保存模型
                self.save_model(result['model'], model_name)
                
                # 如果是最佳模型，保存引用
                if not results or result['mean_score'] > results[self.best_model_name]['mean_score'] if hasattr(self, 'best_model_name') else True:
                    self.best_model = result['model']
                    self.best_model_name = model_name
        
        if results:
            # 保存训练结果
            try:
                results_path = os.path.join(self.model_dir, 'training_results.json')
                with open(results_path, 'w', encoding='utf-8') as f:
                    json.dump(results, f, ensure_ascii=False, indent=2)
                self.logger.info(f"训练结果已保存: {results_path}")
            except Exception as e:
                self.logger.error(f"保存训练结果失败: {str(e)}")
            
            return results
        return None
        
    def save_model(self, model, model_name):
        """保存模型"""
        try:
            # 使用ASCII兼容的文件名
            model_path = os.path.join(self.model_dir, f"{model_name}_model.joblib")
            joblib.dump(model, model_path)
            self.logger.info(f"模型已保存: {model_path}")
            return True
        except Exception as e:
            self.logger.error(f"模型保存失败: {str(e)}")
            return False
            
    def predict(self, X):
        """使用最佳模型进行预测"""
        if not hasattr(self, 'best_model'):
            raise ValueError("模型尚未训练")
        return self.best_model.predict(X)
        
    def get_feature_importance(self, feature_names):
        """获取特征重要性"""
        if not hasattr(self, 'best_model'):
            raise ValueError("模型尚未训练")
            
        importance = None
        if hasattr(self.best_model, 'feature_importances_'):
            importance = self.best_model.feature_importances_
        elif hasattr(self.best_model, 'feature_importance_'):
            importance = self.best_model.feature_importance_
            
        if importance is not None:
            # 确保返回可序列化的数据
            feature_importance = [
                {'feature': str(name), 'importance': float(imp)}
                for name, imp in zip(feature_names, importance)
            ]
            return sorted(
                feature_importance,
                key=lambda x: x['importance'],
                reverse=True
            )
        return None 