# 分析职位描述
import pandas as pd
import ast
from collections import Counter
import jieba
import jieba.analyse

def analyze_job_descriptions():
    # 读取CSV文件
    df = pd.read_csv('data/jobs.csv')
    
    # 删除空值
    df = df.dropna(subset=['工作描述'])
    
    # 将字符串形式的列表转换为实际的列表
    def safe_eval(x):
        try:
            return ast.literal_eval(x)
        except:
            return []
    
    df['工作描述'] = df['工作描述'].apply(safe_eval)
    
    # 统计所有工作描述中出现的关键词
    all_keywords = []
    for keywords in df['工作描述']:
        if isinstance(keywords, list):
            all_keywords.extend(keywords)
    
    # 获取最常见的关键词
    keyword_counts = Counter(all_keywords)
    print("\n最常见的20个关键词:")
    for keyword, count in keyword_counts.most_common(20):
        print(f"{keyword}: {count}")
    
    # 分析岗位名称
    print("\n岗位名称统计:")
    print(df['岗位名'].value_counts().head(10))
    
    # 分析行业分布
    print("\n行业分布:")
    print(df['行业'].value_counts().head(10))
    
    # 根据岗位名称初步分类
    def categorize_job(job_title):
        if pd.isna(job_title):
            return '其他'
        job_title = str(job_title).lower()
        if any(kw in job_title for kw in ['开发', '程序', '工程师', 'developer', '前端', '后端', 'java', 'python', 'c++']):
            return '技术开发'
        elif any(kw in job_title for kw in ['运维', '运营', 'operation', '网络', '系统', '数据库']):
            return '运维运营'
        elif any(kw in job_title for kw in ['设计', 'ui', 'ue', 'designer', '视觉', '交互']):
            return '设计创意'
        elif any(kw in job_title for kw in ['销售', '营销', '客户', '商务', '市场']):
            return '销售市场'
        elif any(kw in job_title for kw in ['产品', 'product', '项目']):
            return '产品管理'
        elif any(kw in job_title for kw in ['人力', '行政', 'hr', '人事']):
            return '人力行政'
        elif any(kw in job_title for kw in ['财务', '会计', '出纳']):
            return '财务'
        else:
            return '其他'
    
    df['岗位类别'] = df['岗位名'].apply(categorize_job)
    print("\n初步岗位分类统计:")
    print(df['岗位类别'].value_counts())
    
    # 分析每个类别的特征关键词
    print("\n各类别特征关键词:")
    for category in df['岗位类别'].unique():
        category_keywords = []
        for keywords in df[df['岗位类别'] == category]['工作描述']:
            if isinstance(keywords, list):
                category_keywords.extend(keywords)
        print(f"\n{category}类岗位最常见关键词:")
        category_counts = Counter(category_keywords)
        for keyword, count in category_counts.most_common(10):
            print(f"{keyword}: {count}")
    
    # 保存处理后的数据
    df.to_csv('data/jobs_processed.csv', index=False, encoding='utf-8')
    print("\n处理后的数据已保存到 data/jobs_processed.csv")

if __name__ == "__main__":
    analyze_job_descriptions() 