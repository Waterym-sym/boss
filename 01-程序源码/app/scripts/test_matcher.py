# 测试匹配器
import os
import sys
import pandas as pd

# 添加项目根目录到Python路径
project_root = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
sys.path.append(project_root)

from model.resume_matcher import ResumeMatcher

def test_matcher():
    # 读取处理后的简历数据
    resumes_df = pd.read_csv('data/resumes_processed.csv')
    
    # 初始化匹配器
    matcher = ResumeMatcher()
    
    # 训练匹配器
    result = matcher.train(resumes_df)
    if result['status'] != 'success':
        print(f"训练失败: {result['message']}")
        return
        
    print("开始测试职位匹配...")
    
    # 测试用例
    test_jobs = [
        {
            'title': 'Python开发工程师',
            'description': '''
            职位要求：
            1. 熟练掌握Python编程语言，熟悉常用框架如Django/Flask
            2. 熟悉Linux操作系统，掌握Git版本控制
            3. 熟悉MySQL、Redis等数据库
            4. 有良好的算法基础和代码规范
            5. 有2年以上Python开发经验
            '''
        },
        {
            'title': '运维工程师',
            'description': '''
            岗位要求：
            1. 熟悉Linux系统管理和Shell脚本编程
            2. 熟悉Docker容器技术和Kubernetes
            3. 熟悉常见监控工具和系统运维
            4. 有网络安全和数据库运维经验
            5. 有3年以上运维经验
            '''
        },
        {
            'title': '人力资源专员',
            'description': '''
            岗位职责：
            1. 负责公司招聘、培训、绩效考核等工作
            2. 熟悉劳动法和社保政策
            3. 有良好的沟通能力和团队协作精神
            4. 有人力资源相关工作经验
            '''
        }
    ]
    
    # 测试每个职位
    for job in test_jobs:
        print(f"\n测试职位: {job['title']}")
        result = matcher.match_job(job['description'], resumes_df)
        
        if result['status'] == 'success':
            matches = result['matches']
            print(f"找到 {len(matches)} 个匹配的简历")
            
            for match in matches[:5]:  # 显示前5个匹配
                print(f"\n匹配得分: {match['match_score']}%")
                print(f"文本相似度: {match['text_similarity']}%")
                print(f"技能匹配度: {match['skill_match']}%")
                print(f"类别: {match['category']}")
                print(f"技能: {', '.join(match['skills'])}")
                print(f"教育背景: {match['education']}")
                if match['experience']:
                    print("工作经验:")
                    for exp in match['experience']:
                        print(f"- {exp['duration']}: {exp['description'][:100]}...")
        else:
            print(f"匹配失败: {result['message']}")
    
    # 测试技能分布分析
    print("\n分析技能分布...")
    result = matcher.analyze_skills_by_category(resumes_df)
    if result['status'] == 'success':
        for category, data in result['skill_distribution'].items():
            print(f"\n{category}常见技能:")
            for skill, count in zip(data['skills'], data['counts']):
                print(f"- {skill}: {count}次")
    
    # 测试类别分布
    print("\n分析简历类别分布...")
    result = matcher.get_category_distribution(resumes_df)
    if result['status'] == 'success':
        dist = result['distribution']
        for label, value in zip(dist['labels'], dist['values']):
            print(f"{label}: {value}份简历")

if __name__ == '__main__':
    test_matcher() 