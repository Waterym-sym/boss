# 模型解释器
import numpy as np
import pandas as pd
import matplotlib.pyplot as plt
import seaborn as sns
from sklearn.preprocessing import StandardScaler
from sklearn.metrics import r2_score
import logging
from datetime import datetime
import os
import traceback

# 配置日志
logging.basicConfig(
    level=logging.INFO,
    format='%(asctime)s - %(levelname)s - %(message)s',
    filename=f'logs/salary_explainer_{datetime.now().strftime("%Y%m%d_%H%M%S")}.log'
)
logger = logging.getLogger(__name__)

class SalaryModelExplainer:
    def __init__(self, model, feature_names, output_dir='model/salary/explanations'):
        """初始化模型解释器"""
        try:
            self.model = model
            self.feature_names = feature_names
            self.output_dir = output_dir
            self.feature_importance = None
            os.makedirs(output_dir, exist_ok=True)
            
            # 设置中文字体
            plt.rcParams['font.sans-serif'] = ['SimHei']
            plt.rcParams['axes.unicode_minus'] = False
            
            logger.info("模型解释器初始化成功")
        except Exception as e:
            logger.error(f"模型解释器初始化失败: {str(e)}\n{traceback.format_exc()}")
            raise
    
    def analyze_feature_importance(self, X=None):
        """分析特征重要性"""
        try:
            logger.info("开始分析特征重要性")
            
            # 获取特征重要性
            if hasattr(self.model, 'feature_importances_'):
                importance = self.model.feature_importances_
                logger.info("使用feature_importances_获取特征重要性")
            elif hasattr(self.model, 'coef_'):
                importance = np.abs(self.model.coef_)
                logger.info("使用coef_获取特征重要性")
            else:
                logger.warning("当前模型不支持特征重要性分析")
                return None
            
            # 创建特征重要性字典
            self.feature_importance = dict(zip(self.feature_names, importance))
            
            # 按重要性排序
            sorted_importance = sorted(
                self.feature_importance.items(),
                key=lambda x: x[1],
                reverse=True
            )
            
            logger.info(f"特征重要性分析完成，共{len(sorted_importance)}个特征")
            return sorted_importance
        except Exception as e:
            logger.error(f"特征重要性分析失败: {str(e)}\n{traceback.format_exc()}")
            return None
    
    def plot_feature_importance(self, top_n=10, save_path=None):
        """绘制特征重要性条形图"""
        try:
            logger.info(f"开始绘制特征重要性条形图，显示top {top_n}个特征")
            
            if self.feature_importance is None:
                self.analyze_feature_importance()
                
            if self.feature_importance is None:
                logger.error("无法获取特征重要性数据")
                return False
                
            # 准备数据
            sorted_importance = sorted(
                self.feature_importance.items(),
                key=lambda x: x[1],
                reverse=True
            )[:top_n]
            
            features = [item[0] for item in sorted_importance]
            importance = [item[1] for item in sorted_importance]
            
            # 绘制条形图
            plt.figure(figsize=(12, 6))
            bars = plt.barh(range(len(features)), importance)
            plt.yticks(range(len(features)), features)
            plt.xlabel('特征重要性')
            plt.title(f'Top {top_n} 特征重要性排序')
            
            # 添加数值标签
            for i, bar in enumerate(bars):
                width = bar.get_width()
                plt.text(width, bar.get_y() + bar.get_height()/2,
                        f'{width:.4f}', ha='left', va='center')
            
            if save_path is None:
                save_path = os.path.join(self.output_dir, 'feature_importance.png')
            
            plt.tight_layout()
            plt.savefig(save_path, dpi=300)
            plt.close()
            
            logger.info(f"特征重要性图已保存: {save_path}")
            return True
        except Exception as e:
            logger.error(f"绘制特征重要性图失败: {str(e)}\n{traceback.format_exc()}")
            return False
    
    def analyze_feature_correlation(self, X, y, save_path=None):
        """分析特征相关性"""
        try:
            logger.info("开始分析特征相关性")
            
            # 合并特征和目标变量
            data = pd.DataFrame(X, columns=self.feature_names)
            data['目标薪资'] = y
            
            # 计算相关性矩阵
            corr_matrix = data.corr()
            
            # 绘制热力图
            plt.figure(figsize=(15, 12))
            mask = np.zeros_like(corr_matrix)
            mask[np.triu_indices_from(mask)] = True
            
            sns.heatmap(
                corr_matrix,
                mask=mask,
                annot=True,
                cmap='coolwarm',
                center=0,
                fmt='.2f',
                square=True,
                linewidths=0.5
            )
            plt.title('特征相关性热力图')
            
            if save_path is None:
                save_path = os.path.join(self.output_dir, 'feature_correlation.png')
            
            plt.tight_layout()
            plt.savefig(save_path, dpi=300)
            plt.close()
            
            logger.info(f"特征相关性热力图已保存: {save_path}")
            return corr_matrix
        except Exception as e:
            logger.error(f"特征相关性分析失败: {str(e)}\n{traceback.format_exc()}")
            return None
            
    def plot_prediction_vs_actual(self, X, y, save_path=None):
        """绘制预测值与实际值对比图"""
        try:
            logger.info("开始绘制预测值与实际值对比图")
            
            # 获取预测值
            y_pred = self.model.predict(X)
            
            # 绘制散点图
            plt.figure(figsize=(10, 8))
            plt.scatter(y, y_pred, alpha=0.5)
            plt.plot([y.min(), y.max()], [y.min(), y.max()], 'r--', lw=2)
            
            plt.xlabel('实际薪资')
            plt.ylabel('预测薪资')
            plt.title('预测值 vs 实际值')
            
            # 添加R²值
            r2 = r2_score(y, y_pred)
            plt.text(0.05, 0.95, f'R² = {r2:.4f}',
                    transform=plt.gca().transAxes,
                    bbox=dict(facecolor='white', alpha=0.8))
            
            if save_path is None:
                save_path = os.path.join(self.output_dir, 'prediction_vs_actual.png')
            
            plt.tight_layout()
            plt.savefig(save_path, dpi=300)
            plt.close()
            
            logger.info(f"预测值与实际值对比图已保存: {save_path}")
            return True
        except Exception as e:
            logger.error(f"绘制预测值与实际值对比图失败: {str(e)}\n{traceback.format_exc()}")
            return False
            
    def plot_residuals(self, X, y, save_path=None):
        """绘制残差分析图"""
        try:
            logger.info("开始绘制残差分析图")
            
            # 获取预测值和残差
            y_pred = self.model.predict(X)
            residuals = y - y_pred
            
            # 创建子图
            fig, (ax1, ax2) = plt.subplots(1, 2, figsize=(15, 6))
            
            # 残差散点图
            ax1.scatter(y_pred, residuals, alpha=0.5)
            ax1.axhline(y=0, color='r', linestyle='--')
            ax1.set_xlabel('预测值')
            ax1.set_ylabel('残差')
            ax1.set_title('残差 vs 预测值')
            
            # 残差分布图
            sns.histplot(residuals, kde=True, ax=ax2)
            ax2.axvline(x=0, color='r', linestyle='--')
            ax2.set_xlabel('残差')
            ax2.set_ylabel('频数')
            ax2.set_title('残差分布')
            
            if save_path is None:
                save_path = os.path.join(self.output_dir, 'residuals_analysis.png')
            
            plt.tight_layout()
            plt.savefig(save_path, dpi=300)
            plt.close()
            
            logger.info(f"残差分析图已保存: {save_path}")
            return True
        except Exception as e:
            logger.error(f"绘制残差分析图失败: {str(e)}\n{traceback.format_exc()}")
            return False
    
    def explain_prediction(self, X_instance):
        """解释单个预测"""
        try:
            logger.info("开始生成预测解释")
            
            # 获取特征重要性
            if self.feature_importance is None:
                self.analyze_feature_importance()
                
            if self.feature_importance is None:
                logger.error("无法获取特征重要性数据")
                return None
                
            # 预测值
            prediction = self.model.predict(X_instance)[0]
            
            # 创建解释字典
            explanation = {
                'prediction': float(prediction),  # 转换为Python原生类型
                'feature_contributions': {}
            }
            
            # 计算每个特征的贡献
            for feature_name, importance in self.feature_importance.items():
                feature_value = float(X_instance[feature_name].values[0])  # 转换为Python原生类型
                explanation['feature_contributions'][feature_name] = {
                    'value': feature_value,
                    'importance': float(importance)  # 转换为Python原生类型
                }
            
            # 按重要性排序
            explanation['feature_contributions'] = dict(
                sorted(
                    explanation['feature_contributions'].items(),
                    key=lambda x: abs(x[1]['importance']),
                    reverse=True
                )
            )
            
            logger.info("预测解释生成完成")
            return explanation
        except Exception as e:
            logger.error(f"生成预测解释失败: {str(e)}\n{traceback.format_exc()}")
            return None
    
    def save_explanations(self, explanations, save_path=None):
        """保存解释结果"""
        try:
            if save_path is None:
                save_path = os.path.join(self.output_dir, 'explanations.json')
            
            import json
            with open(save_path, 'w', encoding='utf-8') as f:
                json.dump(explanations, f, indent=4, ensure_ascii=False)
            
            logger.info(f"解释结果已保存: {save_path}")
            return True
        except Exception as e:
            logger.error(f"保存解释结果失败: {str(e)}\n{traceback.format_exc()}")
            return False 