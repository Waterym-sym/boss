import pymysql
from db_config import get_db_config

def check_table_structure():
    """检查数据库表结构"""
    config = get_db_config()
    try:
        # 建立连接
        connection = pymysql.connect(**config)
        cursor = connection.cursor()
        
        # 获取表结构
        cursor.execute("DESCRIBE cleaned_jobs")
        columns = cursor.fetchall()
        
        print("cleaned_jobs表结构:")
        for column in columns:
            print(column)
            
        # 获取示例数据
        cursor.execute("SELECT * FROM cleaned_jobs LIMIT 1")
        sample = cursor.fetchone()
        
        print("\n示例数据:")
        for key, value in sample.items():
            print(f"{key}: {value}")
            
    except Exception as e:
        print(f"错误: {str(e)}")
    finally:
        if 'connection' in locals():
            connection.close()

if __name__ == "__main__":
    check_table_structure() 