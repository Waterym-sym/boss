# 训练分类器
import os
import sys
import pandas as pd

# 添加项目根目录到Python路径
project_root = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
sys.path.append(project_root)

from model.job_classifier import JobClassifier

def train_model():
    # 读取处理后的数据
    df = pd.read_csv('data/jobs_processed.csv')
    
    # 初始化分类器
    classifier = JobClassifier()
    
    # 训练模型
    result = classifier.train(df)
    
    # 打印训练结果
    if result['status'] == 'success':
        print("模型训练成功！")
        print("\n分类报告:")
        print(result['report'])
        print("\n支持的岗位类别:")
        print(result['categories'])
    else:
        print("模型训练失败:", result['message'])

if __name__ == "__main__":
    train_model() 