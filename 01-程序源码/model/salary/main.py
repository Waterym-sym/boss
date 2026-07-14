# 主程序
import logging
from datetime import datetime
import os
from sqlalchemy import create_engine
from enhanced_data_processor import EnhancedSalaryDataProcessor
from enhanced_model_trainer import EnhancedModelTrainer, EnhancedSalaryPredictor, ModelMonitor

# 配置日志
logging.basicConfig(
    level=logging.INFO,
    format='%(asctime)s - %(levelname)s - %(message)s',
    filename=f'logs/salary_prediction_{datetime.now().strftime("%Y%m%d_%H%M%S")}.log'
)
logger = logging.getLogger(__name__)

def main():
    try:
        # 创建输出目录
        os.makedirs('logs', exist_ok=True)
        os.makedirs('model/salary/trained_models', exist_ok=True)
        os.makedirs('model/salary/explanations', exist_ok=True)
        os.makedirs('model/salary/data', exist_ok=True)
        os.makedirs('model/salary/cache', exist_ok=True)
        os.makedirs('model/salary/metrics', exist_ok=True)
        
        # 数据库连接配置
        db_config = {
            'host': 'localhost',
            'user': 'root',
            'password': '123456',
            'database': 'boss_jobs'
        }
        
        # 创建SQLAlchemy连接字符串
        db_url = f"mysql+pymysql://{db_config['user']}:{db_config['password']}@{db_config['host']}/{db_config['database']}"
        
        # 初始化组件
        processor = EnhancedSalaryDataProcessor()
        trainer = EnhancedModelTrainer()
        monitor = ModelMonitor()
        
        # 加载数据
        if not processor.load_data(db_url):
            logger.error("数据加载失败")
            return
            
        # 特征预处理
        if not processor.preprocess_features():
            logger.error("特征预处理失败")
            return
            
        # 获取特征矩阵
        X, y = processor.get_feature_matrix()
        if X is None or y is None:
            logger.error("特征矩阵生成失败")
            return
            
        # 训练模型
        results = trainer.train_models(X, y)
        if results is None:
            logger.error("模型训练失败")
            return
            
        # 保存最佳模型
        best_model = results[trainer.best_model[0]]['model']
        best_model = trainer.optimize_model_size(best_model)
        
        metadata = {
            'model_type': trainer.best_model[0],
            'performance': {
                'r2_score': trainer.best_model[1]['mean_score'],
                'cv_scores': trainer.best_model[1]['cv_scores'].tolist()
            },
            'feature_names': X.columns.tolist()
        }
        
        version = trainer.save_model_version(best_model, metadata)
        if version is None:
            logger.error("模型保存失败")
            return
            
        # 保存预处理后的数据
        processor.save_preprocessed_data(f'model/salary/data/processed_data_v{version}.csv')
        
        # 初始化预测器
        predictor = EnhancedSalaryPredictor(f'model/salary/versions/model_v{version}.joblib')
        
        # 生成监控报告
        report = monitor.generate_monitoring_report()
        if report:
            logger.info("监控报告生成成功")
            
        logger.info("薪资预测模型训练和部署完成")
        
    except Exception as e:
        logger.error(f"程序执行失败: {str(e)}")

if __name__ == "__main__":
    main()
