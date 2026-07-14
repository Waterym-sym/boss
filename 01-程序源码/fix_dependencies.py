# 修复依赖
#!/usr/bin/env python
# -*- coding: utf-8 -*-

"""
依赖检查和安装脚本
用于检查和安装薪资预测所需的依赖包
"""

import sys
import subprocess
import pkg_resources

def check_and_install_dependencies():
    """检查并安装缺失的依赖包"""
    # 定义所需的依赖包
    required_packages = [
        'pandas>=1.3.0',
        'numpy>=1.20.0',
        'scikit-learn>=1.0.0',
        'xgboost>=1.5.0',
        'lightgbm>=3.3.0',
        'joblib>=1.1.0',
        'flask>=2.0.0',
        'flask-sqlalchemy>=2.5.0',
        'werkzeug>=2.0.0',
        'flask-caching>=1.10.0',
        'python-dateutil>=2.8.2'
    ]
    
    # 检查已安装的包
    installed = {pkg.key for pkg in pkg_resources.working_set}
    missing = []
    
    for package in required_packages:
        package_name = package.split('>=')[0]
        if package_name.lower() not in installed:
            missing.append(package)
    
    # 安装缺失的包
    if missing:
        print(f"发现缺失的依赖包: {', '.join(missing)}")
        print("正在安装缺失的依赖包...")
        
        try:
            # 尝试使用pip安装
            subprocess.check_call([sys.executable, '-m', 'pip', 'install'] + missing)
            print("依赖包安装完成！")
        except subprocess.CalledProcessError:
            print("使用pip安装失败，请手动安装以下依赖包:")
            for package in missing:
                print(f"  - {package}")
            return False
    else:
        print("所有依赖包已安装！")
    
    return True

def main():
    """主函数"""
    print("检查薪资预测所需的依赖包...")
    
    if check_and_install_dependencies():
        print("依赖检查完成，可以运行薪资预测脚本了！")
        print("请运行: python run_salary_prediction.py")
        return 0
    else:
        print("依赖检查失败，请手动安装缺失的依赖包后再运行薪资预测脚本。")
        return 1

if __name__ == "__main__":
    sys.exit(main()) 