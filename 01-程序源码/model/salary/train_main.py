# 主训练流程
import pandas as pd
import numpy as np
import logging
from datetime import datetime
import os
import json
import argparse
from typing import Dict, List, Any, Tuple, Optional

from .model_trainer import SalaryModelTrainer as ModelTrainer
from .data_processor import SalaryDataProcessor as DataProcessor

def setup_logging():
    """配置日志系统"""
    os.makedirs('logs', exist_ok=True)
    logger = logging.getLogger('salary_prediction')
    handler = logging.FileHandler(
        f'logs/training_{datetime.now().strftime("%Y%m%d_%H%M%S")}.log',
        encoding='utf-8'
    )
    handler.setFormatter(
        logging.Formatter('%(asctime)s - %(levelname)s - %(message)s')
    )
    logger.addHandler(handler)
    logger.setLevel(logging.INFO)
    return logger

def load_config(config_path: str) -> Dict:
    """加载配置文件"""
    try:
        with open(config_path, 'r', encoding='utf-8') as f:
            config = json.load(f)
        return config
    except Exception as e:
        raise Exception(f"加载配置文件失败: {str(e)}")

def save_training_results(results: Dict, output_dir: str):
    """保存训练结果"""
    try:
        os.makedirs(output_dir, exist_ok=True)
        output_path = os.path.join(
            output_dir,
            f'training_results_{datetime.now().strftime("%Y%m%d_%H%M%S")}.json'
        )
        with open(output_path, 'w', encoding='utf-8') as f:
            json.dump(results, f, ensure_ascii=False, indent=4)
        return output_path
    except Exception as e:
        raise Exception(f"保存训练结果失败: {str(e)}")

def main():
    """主训练流程"""
    # 解析命令行参数
    parser = argparse.ArgumentParser(description='薪资预测模型训练程序')
    parser.add_argument('--config', type=str, default='config/training_config.json',
                      help='配置文件路径')
    parser.add_argument('--data', type=str, required=True,
                      help='训练数据文件路径')
    parser.add_argument('--output', type=str, default='output',
                      help='输出目录路径')
    args = parser.parse_args()

    try:
        # 设置日志
        logger = setup_logging()
        logger.info("开始训练流程...")

        # 加载配置
        logger.info(f"加载配置文件: {args.config}")
        config = load_config(args.config)

        # 初始化组件
        data_processor = DataProcessor()
        model_trainer = ModelTrainer()

        # 加载和处理数据
        logger.info(f"加载数据: {args.data}")
        df = pd.read_csv(args.data, encoding='utf-8')
        logger.info(f"原始数据形状: {df.shape}")

        # 数据预处理
        logger.info("开始数据预处理...")
        data_processor.df = df
        data_processor.preprocess_features()
        X, y = data_processor.get_feature_matrix()
        if X is None or y is None:
            raise Exception("数据准备失败")
        logger.info(f"特征数量: {X.shape[1]}")

        # 交叉验证多个模型
        logger.info("开始交叉验证...")
        cv_results = model_trainer.cross_validate_models(X, y)
        if cv_results is None:
            raise Exception("交叉验证失败")

        # 选择最佳模型类型
        best_model_type = max(cv_results.items(), key=lambda x: x[1]['test_r2'])[0]
        logger.info(f"最佳模型类型: {best_model_type}")

        # 使用最佳模型类型训练最终模型
        logger.info("训练最终模型...")
        final_model, final_metrics = model_trainer.train_model(X, y, best_model_type)
        if final_model is None or final_metrics is None:
            raise Exception("最终模型训练失败")

        # 保存训练结果
        training_results = {
            'cross_validation_results': cv_results,
            'best_model_type': best_model_type,
            'final_model_metrics': final_metrics,
            'feature_count': X.shape[1],
            'training_samples': len(y),
            'timestamp': datetime.now().strftime("%Y-%m-%d %H:%M:%S")
        }
        
        output_path = save_training_results(training_results, args.output)
        logger.info(f"训练结果已保存到: {output_path}")
        
        logger.info("训练流程完成")

    except Exception as e:
        logger.error(f"训练过程出错: {str(e)}")
        raise

if __name__ == '__main__':
    main() 