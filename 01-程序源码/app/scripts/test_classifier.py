# 测试分类器
import os
import sys
import json

# 添加项目根目录到Python路径
project_root = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
sys.path.append(project_root)

from model.job_classifier import JobClassifier

def test_model():
    # 初始化分类器
    classifier = JobClassifier()
    
    # 加载模型
    if not classifier.load_model():
        print("模型加载失败")
        return
    
    # 测试用例
    test_cases = [
        {
            "description": ["python", "开发", "后端", "数据库", "web", "框架"],
            "expected": "技术开发"
        },
        {
            "description": ["运维", "系统", "网络", "服务器", "监控", "部署"],
            "expected": "运维运营"
        },
        {
            "description": ["全栈", "开发", "前端", "vue", "react", "node.js"],
            "expected": "技术开发"
        }
    ]
    
    # 测试每个用例
    for i, case in enumerate(test_cases, 1):
        print(f"\n测试用例 {i}:")
        print(f"输入描述: {case['description']}")
        print(f"预期类别: {case['expected']}")
        
        # 将列表转换为字符串形式
        description = json.dumps(case['description'])
        result = classifier.predict(description)
        
        if result['status'] == 'success':
            print("预测结果:")
            for pred in result['predictions']:
                print(f"- {pred['category']}: {pred['probability']}%")
        else:
            print(f"预测失败: {result['message']}")

if __name__ == "__main__":
    test_model() 